# Checklist de Segurança Pré-Git e Auditoria de Extensões

Execute este checklist antes de `git commit`, `git push` ou ao integrar novas ferramentas no workspace.

## 1. Higiene de Repositório e Segredos

- Verifique `.gitignore` cobrindo `.env*`, `.next`, `dist`, `node_modules`, `.venv` e caches locais.
- Confira `git status` e `git diff --cached` procurando:
  - Chaves de API, `SERVICE_ROLE_KEY`, senhas reais ou tokens;
  - Scripts SQL de desenvolvimento com `DELETE FROM auth.users` ou senhas fixas antes de promover para `main`/produção.

## 2. Validação Técnica Pós-Edição

- TypeScript / tipagem (quando aplicável): `npm exec tsc -- --noEmit` (ou script de `typecheck` no `package.json`).
- Lint nos arquivos alterados e build completo de produção (`npm run build`).
- Testes automatizados ou fumaça nos fluxos críticos modificados.

## 3. Auditoria de Skills, Plugins e Servidores MCP Externos

Antes de instalar ou aceitar código de terceiros para agentes:

1. Rode a análise estática sem custo de LLM com `skillspector`:
   ```powershell
   skillspector scan "<caminho-ou-url>" --no-llm --format json
   ```
   *(No Windows, omita `--output` e inspecione a saída JSON ou redirecione `stdout` com `[IO.File]::WriteAllText`.)*
2. Leia manualmente `SKILL.md`, scripts executáveis, manifestos MCP e arquivos citados em achados `MEDIUM`, `HIGH` ou `CRITICAL`.
3. Só aprove (`APPROVE`) se o comportamento real no código corresponder exatamente à descrição documentada.
