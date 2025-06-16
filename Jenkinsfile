pipeline {
    agent any
    
    stages {
        stage('Build') {
            steps {
                sh 'docker-compose build'
            }
        }
    }
    
    post {
        success {
            echo 'Build successful!'
            sh '''
                mkdir -p artifacts
                ID=$(docker create rust-string-art:latest)
                docker cp $ID:/app/string_art ./artifacts/string_art
                docker rm -v $ID
            '''
            archiveArtifacts artifacts: 'artifacts/string_art', followSymlinks: false
        }
        failure {
            echo 'Build failed!'
        }
    }
} 