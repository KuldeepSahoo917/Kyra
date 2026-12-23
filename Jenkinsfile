
pipeline {
    agent any

    environment {
        AWS_REGION = 'ap-south-1'
        AWS_ACCOUNT_ID = '001800893431'

        BACKEND_ECR = '001800893431.dkr.ecr.ap-south-1.amazonaws.com/kyra-backend'
        FRONTEND_ECR = '001800893431.dkr.ecr.ap-south-1.amazonaws.com/kyra-frontend'

        GITHUB_CREDENTIALS = 'github-kyra-token'
    }

    stages {

        stage('Checkout') {
            steps {
                echo 'Checking out Kyra source code...'
                checkout scm

                script {
                    env.IMAGE_TAG = sh(
                        script: 'git rev-parse --short=12 HEAD',
                        returnStdout: true
                    ).trim()

                    echo "Image tag: ${env.IMAGE_TAG}"
                }
            }
        }

        stage('Verify Project') {
            steps {
                sh '''
                    pwd
                    ls -la
                    test -f backend/Dockerfile
                    test -f frontend/Dockerfile
                    test -f K8S/backend.yaml
                    test -f K8S/frontend.yaml
                '''
            }
        }

        stage('SonarQube Analysis') {
            steps {
                script {
                    def scannerHome = tool 'SonarScanner'

                    withSonarQubeEnv('SonarQube') {
                        sh "${scannerHome}/bin/sonar-scanner"
                    }
                }
            }
        }

        stage('Quality Gate') {
            steps {
                timeout(time: 5, unit: 'MINUTES') {
                    waitForQualityGate abortPipeline: true
                }
            }
        }

        stage('Build Docker Images') {
            steps {
                sh '''
                    docker compose -f docker-compose.prod.yml build backend frontend

                    docker tag kyra-backend:latest ${BACKEND_ECR}:${IMAGE_TAG}
                    docker tag kyra-frontend:latest ${FRONTEND_ECR}:${IMAGE_TAG}
                '''
            }
        }

        stage('Trivy Security Scan') {
            steps {
                sh '''
                    trivy --config "" image \
                        --scanners vuln \
                        --severity HIGH,CRITICAL \
                        --exit-code 1 \
                        ${BACKEND_ECR}:${IMAGE_TAG}

                    trivy --config "" image \
                        --scanners vuln \
                        --severity HIGH,CRITICAL \
                        --exit-code 1 \
                        ${FRONTEND_ECR}:${IMAGE_TAG}
                '''
            }
        }

        stage('Push Images to ECR') {
            steps {
                sh '''
                    aws ecr get-login-password --region ${AWS_REGION} |
                    docker login \
                        --username AWS \
                        --password-stdin \
                        ${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com

                    docker push ${BACKEND_ECR}:${IMAGE_TAG}
                    docker push ${FRONTEND_ECR}:${IMAGE_TAG}
                '''
            }
        }

        stage('Update Kubernetes Manifests') {
            steps {
                withCredentials([
                    usernamePassword(
                        credentialsId: "${GITHUB_CREDENTIALS}",
                        usernameVariable: 'GIT_USERNAME',
                        passwordVariable: 'GIT_TOKEN'
                    )
                ]) {
                    sh '''
                        set +x

                        sed -i -E \
                          "s#(kyra-backend:).*#\\1${IMAGE_TAG}#" \
                          K8S/backend.yaml

                        sed -i -E \
                          "s#(kyra-frontend:).*#\\1${IMAGE_TAG}#" \
                          K8S/frontend.yaml

                        git config user.name "kyra-jenkins"
                        git config user.email "kyra-jenkins@users.noreply.github.com"

                        git add K8S/backend.yaml K8S/frontend.yaml

                        if git diff --cached --quiet; then
                            echo "No manifest changes detected."
                            exit 0
                        fi

                        git commit -m "chore(gitops): update Kyra images to ${IMAGE_TAG}"

                        AUTH=$(printf '%s' "$GIT_USERNAME:$GIT_TOKEN" | base64 -w 0)

                        git -c http.extraheader="AUTHORIZATION: basic $AUTH" \
                            push origin HEAD:main

                        unset AUTH
                    '''
                }
            }
        }
    }

    post {
        success {
            echo 'Kyra CI/CD pipeline completed successfully!'
            echo 'Argo CD can now synchronize the updated manifests.'
        }

        failure {
            echo 'Kyra pipeline failed. Check the Jenkins console output.'
        }

        always {
            echo 'Kyra pipeline execution finished.'
        }
    }
}


