# code-with-quarkus


Quarkus getting-started: serviço REST simples

Versão: 0.1.0

Repositório de exemplo para praticar desenvolvimento back-end com Java + Quarkus.

Descrição
---------
Projeto mínimo gerado com Quarkus que expõe um endpoint `/hello`.

Pré-requisitos
--------------
- JDK 21 (recomendado Temurin/Adoptium)
- Maven (pode usar o wrapper `mvnw` incluído)
- Git

Como rodar localmente (desenv - Quarkus Dev Mode)
------------------------------------------------
1. Abra um terminal na pasta do projeto.
2. Inicie o modo de desenvolvimento:

```powershell
./mvnw.cmd quarkus:dev
```

3. Acesse o endpoint:

```
http://localhost:8080/hello
```

Build e testes
--------------
- Build (empacotar):

```powershell
./mvnw.cmd -B package
```

- Executar todos os testes (unit + integration):

```powershell
./mvnw.cmd -B verify
```

Preparar antes de subir para o GitHub
-----------------------------------
1. Confirme que `target/` não está commitado. O `.gitignore` já inclui `target`.
2. Revise arquivos sensíveis (nenhum segrego deve ser enviado).

Dicas de migração para outra máquina
------------------------------------
Veja `MIGRATE.md` para passos rápidos: instalar JDK 21, clonar repo, usar `./mvnw.cmd` e rodar `quarkus:dev`.

Contribuições
-------------
Pull requests são bem-vindos. Para dúvidas abra uma issue.

Licença
-------
MIT — veja o arquivo `LICENSE`.
# code-with-quarkus

Projeto exemplo gerado com Quarkus — ponto de partida para aprender a desenvolver back‑end em Java com Quarkus.

Este repositório contém um microserviço pequeno com um endpoint `/hello` e testes automatizados.

## O que tem aqui
- `src/main/java/org/acme/GreetingResource.java` — recurso REST `/hello`.
- `src/test/java/org/acme/GreetingResourceTest.java` — teste que valida o endpoint.
- `pom.xml`, `mvnw`, `.mvn/` — build com Maven wrapper.

## Pré-requisitos
- JDK 21 instalado
- Maven wrapper (`./mvnw` é usado no projeto)
- (Opcional) Docker, se quiser gerar imagens

## Como rodar em modo desenvolvimento
No Windows PowerShell:

```powershell
cd C:\Java\getting-started\code-with-quarkus
.\mvnw.cmd quarkus:dev
# Em outra janela
Invoke-RestMethod http://localhost:8080/hello
```

## Rodar testes

```powershell
.\mvnw.cmd test
```

## Gerar pacote

```powershell
.\mvnw.cmd package -DskipTests
```

## Docker (opcional)
Existem Dockerfiles no diretório `archive/dockerfiles/` (moveram-se aqui para manter o repo limpo). Se quiser construir localmente, instale o Docker e execute:

```powershell
docker build -f src\main\docker\Dockerfile.jvm -t code-with-quarkus:local .
docker run --rm -p 8080:8080 code-with-quarkus:local
```

> Nota: no repositório principal os Dockerfiles foram arquivados em `archive/dockerfiles/` para reduzir ruído — restauração simples se necessário.

## Licença
Este repositório inclui um arquivo `LICENSE` (MIT) — leia e altere conforme sua necessidade.

## Contribuindo
- Abra PRs com alterações pequenas.
- Execute `mvn test` antes de submeter.

---
Arquivo gerado para demonstração e aprendizado.
# code-with-quarkus

This project uses Quarkus, the Supersonic Subatomic Java Framework.

If you want to learn more about Quarkus, please visit its website: <https://quarkus.io/>.

## Running the application in dev mode

You can run your application in dev mode that enables live coding using:

```shell script
./mvnw quarkus:dev
```

> **_NOTE:_**  Quarkus now ships with a Dev UI, which is available in dev mode only at <http://localhost:8080/q/dev/>.

## Packaging and running the application

The application can be packaged using:

```shell script
./mvnw package
```

It produces the `quarkus-run.jar` file in the `target/quarkus-app/` directory.
Be aware that it’s not an _über-jar_ as the dependencies are copied into the `target/quarkus-app/lib/` directory.

The application is now runnable using `java -jar target/quarkus-app/quarkus-run.jar`.

If you want to build an _über-jar_, execute the following command:

```shell script
./mvnw package -Dquarkus.package.jar.type=uber-jar
```

The application, packaged as an _über-jar_, is now runnable using `java -jar target/*-runner.jar`.

## Creating a native executable

You can create a native executable using:

```shell script
./mvnw package -Dnative
```

Or, if you don't have GraalVM installed, you can run the native executable build in a container using:

```shell script
./mvnw package -Dnative -Dquarkus.native.container-build=true
```

You can then execute your native executable with: `./target/code-with-quarkus-1.0.0-SNAPSHOT-runner`

If you want to learn more about building native executables, please consult <https://quarkus.io/guides/maven-tooling>.

## Provided Code

### REST

Easily start your REST Web Services

[Related guide section...](https://quarkus.io/guides/getting-started-reactive#reactive-jax-rs-resources)
