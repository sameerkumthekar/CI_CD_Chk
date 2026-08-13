pipeline {
    agent any

    stages {

        stage('Run MATLAB Tests') {
            steps {
                bat '"C:\\Program Files\\MATLAB\\R2026a\\bin\\matlab.exe" -batch "run_tests"'
            }
        }

       stage('Publish Results') {
            steps {
                junit 'test-results.xml'
            }
        }

    }

}