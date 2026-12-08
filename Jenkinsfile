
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
