FROM eclipse-temurin:17-jdk-alpine AS build
WORKDIR /workspace

COPY gradle/ gradle/
COPY gradlew settings.gradle build.gradle ./
RUN chmod +x gradlew && ./gradlew dependencies --no-daemon || true

COPY src/ src/
RUN ./gradlew bootJar --no-daemon

FROM eclipse-temurin:17-jre-alpine
WORKDIR /app

RUN addgroup -g 1001 -S appgroup && adduser -u 1001 -S appuser -G appgroup

ARG APP_VERSION=dev
ENV APP_VERSION=${APP_VERSION}

COPY --from=build --chown=appuser:appgroup /workspace/build/libs/shoplite.jar /app/shoplite.jar

USER 1001
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "/app/shoplite.jar"]