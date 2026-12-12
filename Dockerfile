# Etapa 1: compila o projeto com o Maven Wrapper e Java 21
FROM eclipse-temurin:21-jdk-alpine AS build
WORKDIR /app

# Primeiro só o que define as dependências: assim o Docker reaproveita
# o download delas enquanto o pom.xml não mudar.
COPY mvnw pom.xml ./
COPY .mvn .mvn
RUN chmod +x mvnw && ./mvnw -B dependency:go-offline

# Depois o código, e gera o .jar sem rodar os testes
COPY src src
RUN ./mvnw -B package -DskipTests

# Etapa 2: só executa o .jar, numa imagem menor que tem apenas o Java (JRE)
FROM eclipse-temurin:21-jre-alpine
WORKDIR /app
COPY --from=build /app/target/*.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
