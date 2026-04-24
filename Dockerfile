FROM sbtscala/scala-sbt:eclipse-temurin-jammy-11.0.22_7_1.9.9_2.13.13 AS build

WORKDIR /build
COPY . .
RUN SKIP_TEST=true sbt "sinks / assembly"

FROM eclipse-temurin:11-jre-jammy

WORKDIR /opt/snowplow

COPY --from=build /build/sinks/target/scala-2.13/snowplow-event-generator /opt/snowplow/snowplow-event-generator

ENTRYPOINT ["/opt/snowplow/snowplow-event-generator"]
