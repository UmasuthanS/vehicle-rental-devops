pipeline {
    agent {
        label 'rootless-docker'
    }

    options {
        skipDefaultCheckout(true)
        disableConcurrentBuilds()
    }

    // For a single trusted main-branch Pipeline from SCM.
    triggers {
        pollSCM('H/5 * * * *')
    }

    stages {

        stage('Checkout GitHub Repository') {
            steps {
                checkout scm
            }
        }

        stage('Verify Rootless Docker') {
            steps {
                sh '''
                    export DOCKER_HOST="unix:///run/user/$(id -u)/docker.sock"

                    docker version
                    docker compose version
                '''
            }
        }
	stage('Terraform Validation') {
   		steps {
       		 dir('terraform') {
           		 sh '''
        	        terraform version
        	        terraform init -backend=false -input=false
        	        terraform fmt -check
        	        terraform validate
        	    '''
      		  }
   		 }
		}
        stage('Backend Tests') {
            steps {
                sh '''
                    export DOCKER_HOST="unix:///run/user/$(id -u)/docker.sock"

                    docker run --rm \
                        -v "$WORKSPACE:/app" \
                        -w /app/Backend \
                        node:24 \
                        sh -c "npm ci && npm test"
                '''
            }
        }

        stage('Frontend Tests') {
            steps {
                sh '''
                    export DOCKER_HOST="unix:///run/user/$(id -u)/docker.sock"

                    docker run --rm \
                        -v "$WORKSPACE:/app" \
                        -w /app/frontend \
                        node:24 \
                        sh -c "npm ci && npm test"
                '''
            }
        }

        stage('Frontend Lint') {
            steps {
                sh '''
                    export DOCKER_HOST="unix:///run/user/$(id -u)/docker.sock"

                    docker run --rm \
                        -v "$WORKSPACE:/app" \
                        -w /app/frontend \
                        node:24 \
                        npm run lint
                '''
            }
        }

        stage('Frontend Build') {
            steps {
                sh '''
                    export DOCKER_HOST="unix:///run/user/$(id -u)/docker.sock"

                    docker run --rm \
                        -v "$WORKSPACE:/app" \
                        -w /app/frontend \
                        node:24 \
                        npm run build
                '''
            }
        }

        stage('Build Docker Images') {
            steps {
                withCredentials([
                    string(
                        credentialsId: 'vehicle-db-password',
                        variable: 'DB_PASSWORD'
                    ),
                    string(
                        credentialsId: 'vehicle-jwt-secret',
                        variable: 'JWT_SECRET'
                    ),
                    string(
                        credentialsId: 'vehicle-mysql-root-password',
                        variable: 'MYSQL_ROOT_PASSWORD'
                    )
                ]) {
                    sh '''
                        export DOCKER_HOST="unix:///run/user/$(id -u)/docker.sock"

                        echo "Building Vehicle Rental Docker Images"

                        docker compose build

                        echo "Docker images built successfully"

                        docker image ls
                    '''
                }
            }
        }

        stage('Push Docker Images to Docker Hub') {
            steps {
                withCredentials([
                    usernamePassword(
                        credentialsId: 'dockerhub-credentials',
                        usernameVariable: 'DOCKER_USER',
                        passwordVariable: 'DOCKER_TOKEN'
                    )
                ]) {
                    sh '''
                        set -eu
                        set +x

                        export DOCKER_HOST="unix:///run/user/$(id -u)/docker.sock"

                        export DOCKER_CONFIG=$(mktemp -d)

                        trap 'docker logout >/dev/null 2>&1 || true; rm -rf "$DOCKER_CONFIG"' EXIT

                        echo "$DOCKER_TOKEN" | docker login \
                            -u "$DOCKER_USER" \
                            --password-stdin

                        for SERVICE in frontend backend database
                        do
                            LOCAL_IMAGE="vehicle-rental-${SERVICE}:local"

                            REMOTE_IMAGE="$DOCKER_USER/vehicle-rental-${SERVICE}"

                            echo "Pushing $SERVICE image"

                            docker tag "$LOCAL_IMAGE" "$REMOTE_IMAGE:$BUILD_NUMBER"

                            docker tag "$LOCAL_IMAGE" "$REMOTE_IMAGE:latest"

                            docker push "$REMOTE_IMAGE:$BUILD_NUMBER"

                            docker push "$REMOTE_IMAGE:latest"
                        done

                        echo "All Docker images pushed successfully"
                    '''
                }
            }
        }

        stage('Deploy to Azure VM') {
            steps {
                withCredentials([
                    sshUserPrivateKey(credentialsId: 'azure-vm-ssh', keyFileVariable: 'AZURE_SSH_KEY', usernameVariable: 'AZURE_USER'),
                    file(credentialsId: 'azure-vm-known-hosts', variable: 'AZURE_KNOWN_HOSTS'),
                    string(credentialsId: 'azure-vm-host', variable: 'AZURE_HOST'),
                    string(credentialsId: 'vehicle-frontend-url', variable: 'FRONTEND_URL'),
                    usernamePassword(credentialsId: 'dockerhub-pull-credentials', usernameVariable: 'DOCKER_USER', passwordVariable: 'DOCKER_PULL_TOKEN'),
                    string(credentialsId: 'vehicle-db-password', variable: 'DB_PASSWORD'),
                    string(credentialsId: 'vehicle-jwt-secret', variable: 'JWT_SECRET'),
                    string(credentialsId: 'vehicle-mysql-root-password', variable: 'MYSQL_ROOT_PASSWORD')
                ]) {
                    sh 'sh scripts/deploy-azure.sh'
                }
            }
        }
    }

    post {
        success {
            echo 'Vehicle Rental CI/CD Pipeline completed successfully!'
        }

        failure {
            echo 'Vehicle Rental CI/CD Pipeline failed. Check Console Output.'
        }

        always {
            echo 'Pipeline execution completed.'
        }
    }
}
