# Build stage: compile the application and create an executable Spring Boot JAR.
FROM gradle:8.14-jdk21 AS builder
WORKDIR /workspace

COPY --chown=gradle:gradle . .
RUN gradle --no-daemon bootJar

# Runtime stage: keep the final image small and free of the Gradle toolchain.
FROM eclipse-temurin:21-jre
WORKDIR /app

COPY --from=builder /workspace/build/libs/*.jar app.jar

EXPOSE 8080
ENV PORT=8080

ENTRYPOINT ["java", "-jar", "/app/app.jar"]
