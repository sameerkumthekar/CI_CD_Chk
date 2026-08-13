pipeline {

    agent any

    stages {

        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Check Environment') {
    steps {
        bat 'where matlab'
        bat 'matlab -version'
        bat 'where git'
        bat 'git --version'
    }
}

        stage('Publish Results') {
            steps {
                junit 'test-results.xml'
            }
        }

    }

}