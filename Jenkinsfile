pipeline {
    agent {
        docker {
            image 'docker:latest'
            args '-v /var/run/docker.sock:/var/run/docker.sock'
        }
    }
    
    stages {
        stage('Build') {
            steps {
                sh 'docker ps'
                sh 'docker build -t rust-string-art:latest .'
            }
        }
        stage('Archive Artifact') {
            steps {
                script {
                    def containerId = sh(script: 'docker create rust-string-art:latest', returnStdout: true).trim()
                    sh "docker cp ${containerId}:/app/string_art ./string_art"
                    sh "docker rm ${containerId}"
                }
                archiveArtifacts artifacts: 'string_art', followSymlinks: false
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