FROM sbt:1.10.6-eclipse-temurin-21 AS builder
WORKDIR /app
COPY project ./project
COPY build.sbt ./
RUN sbt update
COPY . .
RUN sbt stage

FROM eclipse-temurin:21-jre-jammy
WORKDIR /app
RUN groupadd -r appuser && useradd -r -g appuser -u 1001 appuser
COPY --from=builder /app/target/universal/stage ./
EXPOSE 8080
USER 1001
CMD ["bin/scala-play", "-Dhttp.port=8080"]