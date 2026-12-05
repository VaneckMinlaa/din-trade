FROM eclipse-temurin:21-jre
RUN useradd --system --uid 10001 din
WORKDIR /app
COPY target/*.jar app.jar
USER din
EXPOSE 8084
ENTRYPOINT ["java", "-jar", "/app/app.jar"]
