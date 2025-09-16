FROM maven:3.9.4-eclipse-temurin-17

WORKDIR /app

COPY . .

RUN mvn clean package

RUN cp target/*.jar app.jar

CMD ["java", "-jar", "app.jar"]

