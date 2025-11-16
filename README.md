# Terraform CV Project

Ce projet déploie un CV en page web sur des machines virtuelles Vagrant avec Docker et Terraform.

## Architecture

- **VM1** : Port interne Nginx 5005 → Port VM 80 → Port hôte 30080
- **VM2** : Port interne Nginx 5005 → Port VM 80 → Port hôte 30081
- Docker image utilisée : `wajditech/cv-onepage:latest`

## Prérequis

- Windows 10 Home
- Vagrant
- VirtualBox
- Docker installé sur les VM via Ansible/Terraform
- Git (pour le versioning)

## Commandes utiles

### Lancer les VM

vagrant up

Arrêter les VM

vagrant halt

Vérifier le conteneur


vagrant ssh vm1 -c "sudo docker ps"
vagrant ssh vm2 -c "sudo docker ps"

Tester depuis l’hôte
# VM1
curl http://localhost:30080

# VM2
curl http://localhost:30081

Modifier le contenu du CV
Si tu veux changer l’index.html dans le container :

vagrant ssh vm1 -c "sudo docker exec cv_container sh -c 'echo \"<html><body><h1>CV VM1 OK</h1></body></html>\" > /usr/share/nginx/html/index.html; nginx -s reload'"

Structure des fichiers


Vagrantfile : définition des VM

provision.yml : playbook Ansible pour installer Docker/Terraform

main.tf & vars.tf : Terraform pour déployer le container
