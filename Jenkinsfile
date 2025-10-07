pipeline {
  agent any
  environment {
    TF_DIR = "terraform"
  }
  stages {
    stage('Checkout') {
      steps { checkout scm }
    }
    stage('Build Docker') {
      steps {
        sh 'docker build -t myapp:latest . || true'
      }
    }
    stage('Terraform Init') {
      steps {
        dir("${TF_DIR}") {
          sh 'terraform init || true'
        }
      }
    }
    stage('Terraform Plan') {
      steps {
        dir("${TF_DIR}") {
          sh 'terraform plan -no-color || true'
        }
      }
    }
    stage('Apply (manual)') {
      when { branch 'main' }
      steps {
        input message: "Apply Terraform to production?"
        dir("${TF_DIR}") {
          sh 'terraform apply -auto-approve'
        }
      }
    }
  }
  post {
    always { echo 'Pipeline finished' }
  }
}
