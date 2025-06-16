pipeline {
    agent any
    
    stages {
        stage('Build') {
            steps {
                sh 'docker-compose build'
            }
        }
        stage('Extract Artifacts') {
            steps {
                sh '''
                    set -ex
                    mkdir -p artifacts
                    ID=$(docker create rust-string-art:latest)
                    docker cp $ID:/app/string_art ./artifacts/string_art
                    docker rm -v $ID
                    echo "Contents of artifacts directory:"
                    ls -l artifacts
                '''
                archiveArtifacts artifacts: 'artifacts/string_art', followSymlinks: false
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