pipeline {
    agent any

    environment {
        LIQUIBASE_HOME = '/opt/liquibase'
        ORACLE_DRIVER  = '/opt/liquibase/internal/lib/ojdbc8.jar'
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Liquibase Update') {
            steps {
                withCredentials([usernamePassword(
                    credentialsId: 'oracle-credentials',
                    usernameVariable: 'DB_USER',
                    passwordVariable: 'DB_PASS'
                )]) {
                    sh """
                        ${LIQUIBASE_HOME}/liquibase \
                        --url=jdbc:oracle:thin:@192.168.1.9:1521/PRODPDB \
                        --username=${DB_USER} \
                        --password=${DB_PASS} \
                        --driver=oracle.jdbc.OracleDriver \
                        --classpath=${ORACLE_DRIVER} \
                        --changeLogFile=changelog/db.changelog-master.xml \
                        update
                    """
                }
            }
        }
    }

    post {
        success {
            echo '✅ Cambios aplicados exitosamente a Oracle'
        }
        failure {
            echo '❌ Error al aplicar cambios'
        }
    }
}
