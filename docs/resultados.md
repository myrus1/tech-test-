# 📊 Results and Metrics

## System Metrics
- ### **Memory used / available**:
```bash
  total        used        free      shared      buff/cache      available

  Mem:           1.9Gi       736Mi       113Mi       0.0Ki       1.0Gi       985Mi
  Swap:             0B          0B          0B
```

- ### **Disk used / available**:
```bash
Filesystem        Size  Used Avail Use% Mounted on
devtmpfs          4.0M     0  4.0M   0% /dev
tmpfs             951M     0  951M   0% /dev/shm
tmpfs             381M  704K  380M   1% /run
/dev/nvme0n1p1     30G  4.9G   26G  17% /
tmpfs             951M     0  951M   0% /tmp
/dev/nvme0n1p128   10M  1.3M  8.7M  13% /boot/efi
tmpfs             191M     0  191M   0% /run/user/1000
```


## Logs
Located in the [`/logs`](../logs/) folder, organized by container.

## Conclusions
- [✔] All services were successfully deployed in containers.
- [✔] Frontend, backend and database were integrated.
- [⚠] Memory consumption in React and Spring Boot needs improvement.

# 📊 Resultados y Métricas


##  Métricas del sistema
- ### **Memoria usada / disponible**: 
```bash
  total        used        free      shared      buff/cache      available

  Mem:           1.9Gi       736Mi       113Mi       0.0Ki       1.0Gi       985Mi
  Swap:             0B          0B          0B
```
- ### **Disco usado / disponible**:
```bash
Filesystem        Size  Used Avail Use% Mounted on
devtmpfs          4.0M     0  4.0M   0% /dev
tmpfs             951M     0  951M   0% /dev/shm
tmpfs             381M  704K  380M   1% /run
/dev/nvme0n1p1     30G  4.9G   26G  17% /
tmpfs             951M     0  951M   0% /tmp
/dev/nvme0n1p128   10M  1.3M  8.7M  13% /boot/efi
tmpfs             191M     0  191M   0% /run/user/1000
```


##  Logs
Ubicados en la carpeta [`/logs`](../logs/), organizados por contenedor.

##  Conclusiones
- [✔] Se lograron levantar todos los servicios en contenedores.
- [✔] Se integró frontend, backend y base de datos.
- [⚠] Mejorar consumo de memoria en React y Spring Boot.
