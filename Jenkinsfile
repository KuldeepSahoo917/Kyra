
pipeline {
    agent any

    stages {
        stage('Checkout Verification') {
            steps {
                echo 'Kyra CI/CD Pipeline Started!'
                echo 'Source code retrieved from GitHub.'
            }
        }

        stage('Verify Project Structure') {
            steps {
                sh 'pwd'
                sh 'ls -la'
                sh 'ls -la frontend backend'
            }
        }

        stage('Docker Verification') {
            steps {
                sh 'docker version'
                sh 'docker ps'
            }
        }

        stage('Build Frontend Image') {
            steps {
                sh 'docker build -t kyra-frontend-ci:${BUILD_NUMBER} -f frontend/Dockerfile frontend'
            }
        }

        stage('Build Backend Image') {
            steps {
                sh 'docker build -t kyra-backend-ci:${BUILD_NUMBER} -f backend/Dockerfile backend'
            }
        }
    }

    post {
        success {
            echo 'Kyra Docker images built successfully!'
        }
        failure {
            echo 'Pipeline failed. Check the console output.'
        }
    }
}
