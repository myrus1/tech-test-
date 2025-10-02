# Procedures

## Initial Configuration
- Creation of EC2 instance on AWS (Amazon Linux 2).
- Docker installation:
  ```bash
  sudo yum update -y
  sudo yum install docker -y
  ```

## Python Backend (Flask)

### 1. Dockerfile
The file used is located at:
[Dockerfiles/python.Dockerfile](../Dockerfiles/python.Dockerfile)

### 2. Commands used
```bash
  # Image build
  docker build -t python-backend .

  # Container execution
  docker run -d -p 8023:5000 --name python-container python-backend
```

### 3. Validation

Static build generated with npm run build.

Browser access: http://18.209.3.56:8023

Screenshot of the running container:
![Screenshot Python](../docs/img/python_app_running.png)

## React Frontend

### 1. Dockerfile

File: [Dockerfiles/react.Dockerfile](../Dockerfiles/react.Dockerfile)

### 2. Commands

```bash
  # Image build
  docker build -t react-app .

  # Container execution
  docker run -d -p 8024:3000 --name react-container react-app
```

### 3. Validation

Static build generated with npm run build.

Browser access: http://18.209.3.56:8024

Screenshot of the running container:
![Screenshot React](../docs/img/react_app_running.png)

## Java Spring Boot Backend

### 1. Dockerfile

File: [Dockerfiles/spring.Dockerfile](../Dockerfiles/spring.Dockerfile)

### 2. Commands
```bash
  # Image build
  docker build -t springboot-image -f Dockerfiles/spring.Dockerfile .

  # Container execution
  docker run -d -p 8022:8080 --name springboot-container springboot-image
```

### 3. Validation

Maven configured to run Spring Boot.

Browser or Postman access: http://18.209.3.56:8022

Screenshot of the running container:
![Screenshot Spring](../docs/img/spring_app_running.png)

## Node.js Backend

### 1. Dockerfile
  File: [Dockerfiles/node.Dockerfile](../Dockerfiles/node.Dockerfile)

### 2. Commands
```bash
    # Image build
    docker build -t node-image -f Dockerfiles/node.Dockerfile .

    # Container execution
    docker run -d -p 8025:3000 --name node-container node-image
```

### 3. Validation

Node.js configured to listen on port 3000.

Browser access: http://18.209.3.56:8025

Screenshot of the running container:
![Screenshot Node](../docs/img/node_app_running.png)

## Static Web with Nginx

### 1. Dockerfile

 File: [Dockerfiles/nginx.Dockerfile](../Dockerfiles/nginx.Dockerfile)

### 2. Commands
```bash  
  # Image build
  docker build -t page-image -f Dockerfiles/nginx.Dockerfile .

  # Container execution
  docker run -d -p 8026:80 --name web-container page-image
```

### 3. Validation

Static files served from /usr/share/nginx/html.

Browser access: http://18.209.3.56:8026

Screenshot of the running container:
![Screenshot Nginx](../docs/img/nginx_app_running.png)

## MySQL Database

### 1. Dockerfile

 File: [Dockerfiles/mysql.Dockerfile](../Dockerfiles/mysql.Dockerfile)

### 2. Commands
```bash 
  # Image build
  docker build -t sql-image .

  # Container execution
  docker run -d \
    --name sql-container \
    -e MYSQL_ALLOW_EMPTY_PASSWORD=yes \
    -p 3306:3306 \
    mysql:8
```

### 3. Validation

Container running and accessible through port 3306.

Screenshot of the running container:
![Screenshot MySQL](../docs/img/mysql_app_running.png)

## Auxiliary Scripts

### Save Logs

  [save-logs.sh](../scripts/save-logs.sh)

## Change timezone of all containers to Buenos Aires

  [timezone.sh](../scripts/timezone.sh)


#  Procedimientos

##  Configuración inicial
- Creación de instancia EC2 en AWS (Amazon Linux 2).
- Instalación de Docker:
  ```bash
  sudo yum update -y
  sudo yum install docker -y
  ```
 
##  Backend Python (Flask)

### 1. Dockerfile
El archivo utilizado se encuentra en:
[Dockerfiles/python.Dockerfile](../Dockerfiles/python.Dockerfile)

### 2. Comandos utilizados
```bash
  # Construcción de la imagen
  docker build -t python-backend .

  # Ejecución del contenedor
  docker run -d -p 8023:5000 --name python-container python-backend
```
### 3. Validación

Build estático generado con npm run build.

Acceso desde navegador: http://18.209.3.56:8023

Screenshot del contenedor en ejecución:
![Screenshot Python](../docs/img/python_app_running.png)



##  Frontend React
### 1. Dockerfile

Archivo: [Dockerfiles/react.Dockerfile](../Dockerfiles/react.Dockerfile)

### 2. Comandos

```bash
  # Construcción de la imagen
  docker docker build -t react-app .

  # Ejecución del contenedor
  docker run -d -p 8024:3000 --name react-container react-app
```

### 3. Validación

Build estático generado con npm run build.

Acceso desde navegador: http://18.209.3.56:8024

Screenshot del contenedor en ejecución:
![Screenshot React](../docs/img/react_app_running.png)


##  Backend Java Spring Boot
### 1. Dockerfile

Archivo: [Dockerfiles/spring.Dockerfile](../Dockerfiles/spring.Dockerfile)

### 2. Comandos
```bash
  #Build de la imagen
  docker build -t springboot-image -f Dockerfiles/spring.Dockerfile .

  #Ejecución del contenedor
docker run -d -p 8022:8080 --name springboot-container springboot-image
```
### 3. Validación

Maven configurado para ejecutar Spring Boot.

Acceso desde navegador o Postman: http://18.209.3.56:8022

Screenshot del contenedor en ejecución:
![Screenshot Spring](../docs/img/spring_app_running.png)


##  Backend Node.js
### 1. Dockerfile
  Archivo: [Dockerfiles/node.Dockerfile](../Dockerfiles/node.Dockerfile)
  

### 2. Comandos
```bash
    #Construcción de la imagen
    docker build -t node-image -f Dockerfiles/node.Dockerfile .

    #Ejecución del contenedor
    docker run -d -p 8025:3000 --name node-container node-image
```
### 3. Validación

Node.js configurado para escuchar en puerto 3000.

Acceso desde navegador: http://18.209.3.56:8025

Screenshot del contenedor en ejecución:
![Screenshot Node](../docs/img/node_app_running.png)


##  Web estática con Nginx
### 1. Dockerfile

 Archivo: [Dockerfiles/nginx.Dockerfile](../Dockerfiles/nginx.Dockerfile)

### 2. Comandos
```bash  
  #Build de la imagen
  docker build -t page-image -f Dockerfiles/nginx.Dockerfile .

  #Ejecución del contenedor
  docker run -d -p 8026:80 --name web-container page-image
```
### 3. Validación

Archivos estáticos servidos desde /usr/share/nginx/html.

Acceso desde navegador: http://18.209.3.56:8026

Screenshot del contenedor en ejecución:
![Screenshot Nginx](../docs/img/nginx_app_running.png)

##  Base de datos MySQL
### 1. Dockerfile

 Archivo: [Dockerfiles/mysql.Dockerfile](../Dockerfiles/mysql.Dockerfile)

### 2. Comandos
```bash 
  #Build imagen 
  docker build -t sql-image .

  #Ejecución del contenedor
  docker run -d \
    --name sql-container \
    -e MYSQL_ALLOW_EMPTY_PASSWORD=yes \
    -p 3306:3306 \
    mysql:8
```
### 3. Validación

Contenedor corriendo y accesible por puerto 3306.

Screenshot del contenedor en ejecución:
![Screenshot MySQL](../docs/img/mysql_app_running.png)

##  Scripts auxiliares

###  Guardar Logs

  [save-logs.sh](../scripts/save-logs.sh)

##  Cambiar timezone de todos los contenedores a Buenos Aires


  [timezone.sh](../scripts/timezone.sh)


