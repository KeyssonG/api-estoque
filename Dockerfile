# Etapa 1: Build da aplicação Java com Gradle
FROM gradle:8-jdk21 AS builder

# Define o diretório de trabalho
WORKDIR /app

# Copia os arquivos de configuração do Gradle primeiro para cache
COPY build.gradle settings.gradle ./

# Copia o código fonte
COPY src ./src

# Executa o build do projeto (sem testes para agilizar o build do Docker)
RUN gradle clean bootJar -x test

# Etapa 2: Imagem final para execução
FROM amazoncorretto:21

WORKDIR /app

# Copia o JAR gerado na etapa de build
COPY --from=builder /app/build/libs/*.jar /app/estoque.jar

# Expõe a porta da aplicação
EXPOSE 8090

# Comando de inicialização
CMD ["java", "-jar", "/app/estoque.jar"]
