# The jar is built and tested by the pipeline, the image only packages it.
FROM gcr.io/distroless/java21-debian12:nonroot@sha256:7e37784d94dccbf5ccb195c73b295f5ad00cd266512dfbac12eb9c3c28f8077d
ARG APP_COMMIT=unknown
ENV APP_COMMIT=${APP_COMMIT}
WORKDIR /app
COPY target/app.jar app.jar
USER 65532:65532
EXPOSE 8080
ENTRYPOINT ["java", "-XX:MaxRAMPercentage=75", "-jar", "app.jar"]
