# 📝 Procedimientos

## 🔹 Configuración inicial
- Creación de instancia EC2 en AWS (Amazon Linux 2).
- Instalación de Docker:
  ```bash
  sudo yum update -y
  sudo yum install docker -y
  ```
 
## 🐍 Backend Python (Flask)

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



## ⚛️ Frontend React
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


## ☕ Backend Java Spring Boot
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


## 🟢 Backend Node.js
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


## 🌐 Web estática con Nginx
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

## 🐬 Base de datos MySQL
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

## 🔹 Scripts auxiliares

### 💾 Guardar Logs

  [save-logs.sh](../scripts/save-logs.sh)

## ⏱ Cambiar timezone de todos los contenedores a Buenos Aires


  [timezone.sh](../scripts/timezone.sh)


