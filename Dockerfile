# Build both Java applications from the Maven reactor.
FROM maven:3.9-eclipse-temurin-21 AS java-build
WORKDIR /src
COPY pom.xml .
COPY webapp/pom.xml webapp/pom.xml
COPY modulo-AI/EurekaServer/pom.xml modulo-AI/EurekaServer/pom.xml
RUN mvn -B -f pom.xml dependency:go-offline
COPY webapp/src webapp/src
COPY modulo-AI/EurekaServer/src modulo-AI/EurekaServer/src
RUN mvn -B -f pom.xml -DskipTests package

# Runtime image: one public web process plus internal Eureka, Uova and PostgreSQL.
FROM eclipse-temurin:21-jre-jammy
ENV DEBIAN_FRONTEND=noninteractive \
    UOVA_SERVICE_PORT=8050 \
    AIMODULE_PORT=8761 \
    PORT=8080 \
    POSTGRES_DB=pollai \
    POSTGRES_USER=pollai \
    SPRING_DATASOURCE_URL=jdbc:postgresql://127.0.0.1:5432/pollai \
    SPRING_DATASOURCE_USERNAME=pollai \
    SPRING_DATASOURCE_PASSWORD=pollai

RUN apt-get update && apt-get install -y --no-install-recommends \
      postgresql python3 python3-pip python3-venv curl \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY --from=java-build /src/webapp/target/WebApp-1.0.0.war /app/webapp.war
COPY --from=java-build /src/modulo-AI/EurekaServer/target/EurekaServer-1.0.0.jar /app/eureka.jar
COPY modulo-AI/UovaService/requirements.txt /app/uova/requirements.txt
RUN python3 -m venv /opt/uova-venv \
    && /opt/uova-venv/bin/pip install --no-cache-dir -r /app/uova/requirements.txt
COPY modulo-AI/UovaService/flask_app.py modulo-AI/UovaService/uova_model.py modulo-AI/UovaService/uova_model.pkl /app/uova/
COPY docker-entrypoint.sh /app/docker-entrypoint.sh
RUN chmod +x /app/docker-entrypoint.sh \
    && echo 'host all all 127.0.0.1/32 scram-sha-256' >> /etc/postgresql/14/main/pg_hba.conf \
    && echo "listen_addresses = '127.0.0.1'" >> /etc/postgresql/14/main/postgresql.conf

EXPOSE 8080
ENTRYPOINT ["/app/docker-entrypoint.sh"]
