terraform {
  required_providers { local = { source = "hashicorp/local" } }
}
provider "local" {}

resource "null_resource" "flask_deploy" {
  triggers = { run_id = timestamp() }
  provisioner "local-exec" {
    command = "ansible-playbook -i 'localhost,' -c local /home/thoma22/iac-demo/ansible/flask.yml"
  }
}
