resource "aws_instance" "main" {
  count = var.instance_count

  ami                         = data.aws_ami.ubuntu.id
  instance_type               = var.instance_type
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = [var.security_group_id]
  key_name                    = var.key_name
  associate_public_ip_address = true
  tags                        = var.tags
}


resource "null_resource" "update_web_server" {
  count = var.instance_count

  triggers = {
    playbook_hash = filemd5("${path.root}/playbook.yaml")
  }

  connection {
    type        = "ssh"
    user        = "ubuntu"
    private_key = var.private_key_pem
    host        = aws_instance.main[count.index].public_ip
  }

  provisioner "file" {
    source      = "${path.root}/playbook.yaml"
    destination = "/home/ubuntu/playbook.yml"
  }

  provisioner "remote-exec" {
    inline = [
      "export DEBIAN_FRONTEND=noninteractive",
      "sudo apt-get update -y",
      "sudo apt-get install software-properties-common -y",
      "sudo add-apt-repository --yes --update ppa:ansible/ansible",
      "sudo apt-get install ansible -y",
      "ansible-playbook /home/ubuntu/playbook.yml"
    ]
  }
}
