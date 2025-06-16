pipeline {
    agent any
    options {
        skipDefaultCheckout()
    }
    
    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }
        stage('Build') {
            steps {
                sh 'docker build -t rust-string-art:latest .'
            }
        }
        stage('Extract Artifacts') {
            steps {
                sh '''
                    set -ex
                    mkdir -p artifacts
                    ID=$(docker create rust-string-art:latest)
                    echo "Created container $ID to extract artifact"
                    docker cp $ID:/app/string_art ./artifacts/string_art
                    echo "Artifact copied, removing container $ID"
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