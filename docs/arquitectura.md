# 🏗️ Arquitectura del Sistema

## 📌 Diagrama de arquitectura
![Arquitectura General](./img/arquitectura.png)

## 📌 Descripción
- **Frontend**: React → interfaz web para el usuario.
- **Backend**: Java con Spring Boot → lógica de negocio y API REST.
- **Base de datos**: MySQL → persistencia de datos.
- **Scripts auxiliares**: Python y Bash.
- **Infraestructura**: Instancia AWS con Linux.
- **Contenedores**: Docker para empaquetar y desplegar los servicios.

## 📌 Flujo general
1. El usuario accede mediante el frontend (React).
2. El frontend se comunica con el backend (Spring Boot) a través de API REST.
3. El backend persiste y consulta información en MySQL.
4. Todos los servicios corren en contenedores Docker sobre AWS.
