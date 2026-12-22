FROM eclipse-temurin:21-jdk-alpine AS builder
WORKDIR /workspace

COPY gradlew settings.gradle build.gradle ./
COPY gradle ./gradle
RUN chmod +x gradlew && ./gradlew --version

COPY src ./src
RUN ./gradlew clean test bootJar --no-daemon

FROM eclipse-temurin:21-jre-alpine AS runtine
RUN addgroup -S labgroup && adduser -S labuser -G labgroup
WORKDIR /app

COPY --from=builder /workspace/build/libs/*.jar app.jar
USER labuser

EXPOSE 8080
ENV JAVA_OPS="-XX:+UseContainerSupport --XX:MaxRAMPercentage=75.0"
ENTRYPOINT ["sh", "-c", "exec java $JAVA_OPTS -jar app.jar"]
