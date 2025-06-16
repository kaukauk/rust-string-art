pipeline {
    agent any
    
    stages {
        stage('Build') {
            steps {
                sh 'docker-compose build'
            }
        }
        
        stage('Run') {
            steps {
                sh 'docker-compose up -d'
            }
        }
        
        stage('Check Container Status') {
            steps {
                sh 'docker ps -a | grep rust-string-art-container'
            }
        }
    }
    
    post {
        always {
            // Clean up after the build
            sh 'docker-compose down || true'
        }
        success {
            echo 'Build and run successful!'
        }
        failure {
            echo 'Build or run failed!'
        }
    }
} 