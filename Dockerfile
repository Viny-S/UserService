#Use Official OpenJDK Image
FROM eclipse-temurin:21-jdk-jammy

#Create app directory inside Container
WORKDIR /app

#Copy the built jar file
COPY target/UserService-0.0.1-SNAPSHOT.jar app.jar

#Expose port 8080
EXPOSE 8080

#Run the Application
ENTRYPOINT ["java", "-jar", "app.jar"]