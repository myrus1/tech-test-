FROM maven:3.9.3-eclipse-temurin-8

WORKDIR /app

COPY . .

EXPOSE 8080

CMD ["mvn", "spring-boot:run"]