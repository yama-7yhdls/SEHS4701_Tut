# ── Stage 1: compile SumServlet.java ──────────────────────────────────────────
FROM tomcat:10.1-jdk17 AS builder

WORKDIR /build
COPY src/SumServlet.java .

# Use Tomcat's bundled servlet API jar for compilation
RUN javac -cp /usr/local/tomcat/lib/servlet-api.jar SumServlet.java

# ── Stage 2: deploy to Tomcat ─────────────────────────────────────────────────
FROM tomcat:10.1-jdk17

# Remove default Tomcat sample webapps
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy JSPs and WEB-INF into ROOT webapp
COPY webapp/ /usr/local/tomcat/webapps/ROOT/

# Copy compiled servlet class into WEB-INF/classes
RUN mkdir -p /usr/local/tomcat/webapps/ROOT/WEB-INF/classes
COPY --from=builder /build/SumServlet.class \
     /usr/local/tomcat/webapps/ROOT/WEB-INF/classes/

EXPOSE 8080
CMD ["catalina.sh", "run"]
