FROM eclipse-temurin:21-jre-jammy

# Set up the app directory for the JAR file
WORKDIR /app

# Download the latest Geyser-Standalone.jar
RUN apt-get update && apt-get install -y wget && \
    wget -O Geyser-Standalone.jar "https://download.geysermc.org/v2/projects/geyser/versions/latest/builds/latest/downloads/standalone" && \
    apt-get clean

# Set up the data directory for your config files
WORKDIR /data
VOLUME /data

# Expose the default Bedrock port
EXPOSE 19132/udp

# Run the jar from the /data directory so configs are generated there
CMD ["java", "-Xms256M", "-Xmx512M", "-jar", "/app/Geyser-Standalone.jar"]