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
![Screenshot Spring](..\docs\img\spring_app_running.png)


## 🟢 Backend Node.js
### 1. Dockerfile
  Archivo: [Dockerfiles/node.Dockerfile](..Dockerfiles/node.Dockerfile)
  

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


🌐 Web estática con Nginx
1. Dockerfile

Archivo: Dockerfiles/nginx.Dockerfile

2. Comandos
# Build de la imagen
docker build -t page-image -f Dockerfiles/nginx.Dockerfile .

# Ejecución del contenedor
docker run -d -p 8026:80 --name web-container page-image

3. Validación

Archivos estáticos servidos desde /usr/share/nginx/html.

Acceso desde navegador: http://<IP>:8026

Screenshot del contenedor en ejecución:


🐬 Base de datos MySQL
1. Dockerfile

Archivo: Dockerfiles/sql.Dockerfile

2. Comandos
# Ejecución del contenedor
docker run -d \
  --name sql-container \
  -e MYSQL_ALLOW_EMPTY_PASSWORD=yes \
  -p 3306:3306 \
  mysql:8

3. Validación

Contenedor corriendo y accesible por puerto 3306.

Screenshot del contenedor en ejecución:


🔹 Scripts auxiliares
save-logs.sh
#!/bin/bash
BASE_DIR="./logs"
mkdir -p "$BASE_DIR"

containers=$(docker ps -a --format "{{.Names}}")

for name in $containers; do
  log_dir="$BASE_DIR/$name"
  mkdir -p "$log_dir"
  log_file="$log_dir/container_$(date +%F).log"
  echo ">> Guardando logs de $name en $log_file"
  docker logs -f "$name" >"$log_file" 2>&1 &
done

timezone.sh
#!/bin/bash
# Cambiar timezone de todos los contenedores a Buenos Aires
containers=(python-container react-container springboot-container node-container web-container sql-container)

for name in "${containers[@]}"; do
  echo ">> Reiniciando $name con TZ America/Argentina/Buenos_Aires"
  docker rm -f "$name" >/dev/null 2>&1
  docker run -d --name "$name" -e TZ=America/Argentina/Buenos_Aires "$name"
done
