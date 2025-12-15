# MIGRATE - Como retomar este projeto em outra máquina

Passos rápidos para clonar e configurar o projeto em um novo PC.

1) Pré-requisitos na nova máquina
- Instalar JDK 21 (Temurin/Adoptium recomendado)
- Instalar Git
- Se quiser usar Docker/containers: instalar Docker Desktop (recomendo WSL2 no Windows)

2) Clonar o repositório

```powershell
git clone https://github.com/SEU_USUARIO/SEU_REPO.git
cd SEU_REPO
```

3) Usar o Maven wrapper (não precisa instalar o Maven global)

```powershell
./mvnw.cmd -B -DskipTests package   # build rápido
./mvnw.cmd quarkus:dev              # roda em dev mode
```

4) Rodar testes

```powershell
./mvnw.cmd -B verify
```

5) Notas sobre ambiente e Docker
- Se usar Docker: instale Docker Desktop e atualize WSL (se necessário):
  `wsl --update`
- Para gerar imagens, existem Dockerfiles em `archive/dockerfiles` (se quiser rebuild localmente).

6) Problemas comuns
- Se `java` não for encontrado: confirme `JAVA_HOME` e PATH.
- Se faltar dependências Maven: rode `./mvnw.cmd -B -DskipTests package` para baixar as dependências.

7) Contato e suporte
Abra uma issue no repositório se encontrar problemas ao rodar na nova máquina.
