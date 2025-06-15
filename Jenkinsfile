pipeline {
    agent any

    stages {
        stage('Build and Run Docker Container') {
            steps {
                script {
                    // Build the Docker image
                    docker.build('rust-string-art')

                    // Run the Docker container
                    docker.image('rust-string-art').run()
                }
            }
        }
    }
} 