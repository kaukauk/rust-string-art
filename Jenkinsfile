pipeline {
    agent any
    
    stages {
        stage('Build') {
            steps {
                sh 'docker build -t rust-string-art:latest .'
            }
        }
    }
    
    post {
        success {
            echo 'Build successful!'
        }
        failure {
            echo 'Build failed!'
        }
    }
} 