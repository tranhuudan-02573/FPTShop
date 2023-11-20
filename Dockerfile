# Use an official OpenJDK 11 image as the base image for the build stage
FROM openjdk:11-jdk-slim as builder  

# Install necessary tools (git, Maven)
RUN apt-get update && apt-get install -y git maven && apt-get install -y vim

# Set the working directory
WORKDIR /project_web

# Copy the source code into the working directory in the container
COPY . .

# Build the application using Maven
RUN mvn clean package

# Use an official Tomcat image for the final image
FROM docker.io/library/tomcat:9-jre11

# Set the working directory
WORKDIR /usr/local/tomcat/webapps

# Remove the existing ROOT directory
RUN rm -rf ROOT

# Copy the WAR file from the build stage into the webapps directory
COPY /project_web/target/project_web.war ROOT.war

# Expose port 8080
EXPOSE 8080

# Set the encoding to UTF-8
ENV LANG=C.UTF-8
ENV LC_ALL=C.UTF-8

# Start Tomcat
CMD ["catalina.sh", "run"]

