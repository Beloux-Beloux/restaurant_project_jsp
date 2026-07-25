# Build stage
FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /app
COPY pom.xml .
RUN mvn dependency:go-offline -B
COPY src ./src
RUN mvn clean package -B -DskipTests

# Runtime stage
FROM tomcat:10-jdk17-temurin
RUN rm -rf /usr/local/tomcat/webapps/*
COPY --from=build /app/target/restaurant-app.war /usr/local/tomcat/webapps/ROOT.war

# Variables d'environnement
ENV DB_URL=jdbc:postgresql://localhost:5432/restaurant_db
ENV DB_USER=postgres
ENV DB_PASSWORD=postgres
ENV AUTH_USER=admin
ENV AUTH_PASSWORD=admin123

EXPOSE 8080

# On supprime le HEALTHCHECK Docker
# (Render gère ses propres healthchecks sur le port public)

CMD ["catalina.sh", "run"]