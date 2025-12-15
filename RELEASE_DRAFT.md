# Release draft — v0.1.0

Status: Draft

Resumo
------
Versão inicial do projeto "code-with-quarkus" — um serviço REST mínimo com Quarkus que expõe `/hello` e inclui testes automatizados e configuração básica de CI.

Principais mudanças desta release
--------------------------------
- Projeto inicial importado e higienizado (README, .gitignore, .gitattributes).
- Workflow de CI (GitHub Actions) adicionado para executar `./mvnw -B verify`.
- Script auxiliar `scripts/push-to-github.ps1` incluído e corrigido.
- Documentação de migração (`MIGRATE.md`, `CHECKLIST.md`) adicionada.

Como validar (local)
---------------------
1. Clone o repositório e entre na pasta:

```powershell
git clone https://github.com/ViniciusWalt/code-with-quarkus.git
cd code-with-quarkus
```

2. Rodar em modo dev:

```powershell
.\mvnw.cmd quarkus:dev
# acessar http://localhost:8080/hello
```

3. Executar testes:

```powershell
.\mvnw.cmd -B verify
```

Publicar release
-----------------
1. Criar tag anotada localmente e empurrar:

```powershell
git tag -a v0.1.0 -m "v0.1.0 initial"
git push origin v0.1.0
```

2. Criar release no GitHub via interface web ou via `gh`:

```powershell
gh release create v0.1.0 -t "v0.1.0" -n "Initial release: small Quarkus starter with tests and CI"
```

Notas
-----
- Esta é uma release inicial; quaisquer dados sensíveis foram excluídos antes do push.
- Se preferir, eu posso gerar a tag e o release draft localmente, mas a operação de push exige suas credenciais no seu ambiente (ou token/configuração do `gh`).
