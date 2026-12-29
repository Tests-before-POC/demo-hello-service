# The jar is built and tested by the pipeline, the image only packages it.
FROM gcr.io/distroless/java21-debian13:nonroot@sha256:249e69f52732caa6fe4d316fbad209a624ca9652f9c3f61a0dfc91105bdee0e3
ARG APP_COMMIT=unknown
ENV APP_COMMIT=${APP_COMMIT}
WORKDIR /app
COPY target/app.jar app.jar
USER 65532:65532
EXPOSE 8080
ENTRYPOINT ["java", "-XX:MaxRAMPercentage=75", "-jar", "app.jar"]
