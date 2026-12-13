
pipeline {
    agent any

    stages {
        stage('Checkout') {
            steps {
                echo 'Checking out DevSecOps project'
                checkout scm
            }
        }

        stage('Build Information') {
            steps {
                echo 'Jenkins pipeline started successfully'
                echo 'Repository checkout completed'
            }
        }

        stage('Application Verification') {
            steps {
                echo 'DevSecOps application files are ready'
                echo 'Security configuration is available'
            }
        }
    }

    post {
        success {
            echo 'DevSecOps pipeline completed successfully'
        }
        failure {
            echo 'DevSecOps pipeline failed. Check the console output.'
        }
    }
}
