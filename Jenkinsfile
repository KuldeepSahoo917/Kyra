
pipeline {
    agent any

    stages {

        stage('Checkout Verification') {
            steps {
                echo 'Kyra CI/CD Pipeline Started!'
                echo 'Jenkins is executing the pipeline.'
            }
        }

        stage('Verify Project Structure') {
            steps {
                sh 'pwd'
                sh 'ls -la'
                sh 'ls -la frontend backend'
            }
        }

        stage('SonarQube Code Analysis') {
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
                sh 'docker compose -f docker-compose.prod.yml build backend frontend'
            }
        }

        stage('Trivy Security Scan') {
            steps {
                echo 'Scanning Kyra backend image...'
                sh 'trivy image --scanners vuln --severity HIGH,CRITICAL kyra-backend:latest'

                echo 'Scanning Kyra frontend image...'
                sh 'trivy image --scanners vuln --severity HIGH,CRITICAL kyra-frontend:latest'
            }
        }
    }

    post {
        success {
            echo 'Kyra pipeline completed successfully!'
        }

        failure {
            echo 'Kyra pipeline failed. Check the console output.'
        }
    }
}
