pipeline {
    agent any
    
    stages {
        stage('Build') {
            steps {
                sh 'docker build -t rust-string-art:latest .'
            }
        }
        stage('Archive Artifact') {
            steps {
                echo "Starting artifact archival process."
                script {
                    echo "Creating a container from the 'rust-string-art:latest' image."
                    def containerId = sh(script: 'docker create rust-string-art:latest', returnStdout: true).trim()
                    echo "Container created with ID: ${containerId}"

                    echo "Copying the 'string_art' binary from the container."
                    sh "docker cp ${containerId}:/app/string_art ./string_art"
                    echo "Binary copied."

                    echo "Verifying the binary exists in the workspace."
                    sh "ls -l string_art"

                    echo "Removing the temporary container."
                    sh "docker rm ${containerId}"
                    echo "Container removed."
                }
                echo "Archiving the 'string_art' binary."
                archiveArtifacts artifacts: 'string_art', followSymlinks: false
                echo "Artifact 'string_art' has been archived."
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
        cleanup {
            echo 'Cleaning up workspace...'
            deleteDir() 
        }
    }
} 