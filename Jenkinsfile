```groovy
pipeline {
    agent any

    stages {
        stage('Deploy') {
            steps {
                sh './scripts/deploy.sh'
            }
        }

        stage('Health Check') {
            steps {
                sh './scripts/health_check.sh'
            }
        }
    }

    post {
        failure {
            sh './scripts/rollback.sh'
        }
    }
}