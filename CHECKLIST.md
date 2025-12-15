# QUICK CHECKLIST — clonar e continuar em outra máquina

Passos rápidos para clonar este repositório em outra máquina e retomar o desenvolvimento.

1) Clonar o repositório

```powershell
git clone https://github.com/ViniciusWalt/code-with-quarkus.git
cd code-with-quarkus
```

2) Usar o Maven wrapper para build e dev mode

```powershell
# build (baixa dependências)
./mvnw.cmd -B -DskipTests package

# executar em modo desenvolvimento (hot reload)
./mvnw.cmd quarkus:dev
```

3) Rodar testes

```powershell
./mvnw.cmd -B verify
```

4) Se usar Docker (opcional)

```powershell
# Instale Docker Desktop (WSL2 recomendado no Windows)
# Veja Dockerfiles em archive/dockerfiles/ se quiser criar imagem local
```

5) Notas rápidas
- Se `java` não for encontrado, instale o JDK 21 e ajuste `JAVA_HOME`.
- Para subir alterações: `git add -A && git commit -m "msg" && git push`.
