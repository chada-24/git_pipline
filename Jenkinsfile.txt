pipeline {
    agent any

    tools {
        jdk 'jdk11'
    }

    stages {
        stage('Build & Test') {
            steps {
                bat 'build.bat'
            }
        }

        stage('Archive') {
            steps {
                archiveArtifacts artifacts: 'app.jar', fingerprint: true
            }
        }
    }

    post {
        always {
            echo 'Pipeline completed'
            cleanWs()
        }
    }
}
