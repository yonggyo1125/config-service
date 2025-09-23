FROM openjdk:21-jdk
ARG JAR_FILE=build/libs/*.jar
COPY ${JAR_FILE} app.jar
ENV EUREKA_URL=http://localhost:3051/eureka/
ENTRYPOINT ["java", "-jar", "app.jar", "---eureka.client.serviceUrl.defaultZone=${EUREKA_URL}"]

EXPOSE 3050