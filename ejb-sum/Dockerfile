# ── Stage 1: build WAR with Maven ─────────────────────────────────────────────
FROM maven:3.9-eclipse-temurin-11 AS builder

WORKDIR /build

# Cache dependency downloads separately from source changes
COPY pom.xml .
RUN mvn dependency:go-offline -q

COPY src/ src/
RUN mvn clean package -DskipTests -q

# ── Stage 2: deploy to TomEE Plus (Tomcat + EJB container) ───────────────────
FROM tomee:9.1-jre17-plus

# Remove default sample webapps
RUN rm -rf /usr/local/tomee/webapps/*

# Deploy WAR as ROOT context so app is served at /
COPY --from=builder /build/target/ejb-sum.war /usr/local/tomee/webapps/ROOT.war

EXPOSE 8080
CMD ["catalina.sh", "run"]
