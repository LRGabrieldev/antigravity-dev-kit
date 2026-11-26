# Fluxo Padrão de Engenharia, Segurança e Pesquisa

Estas diretrizes aplicam-se a todos os projetos e workspaces executados com o agente.

## 1. Segurança Obrigatória Antes de Qualquer Git

Antes de executar `git commit` ou `git push`:

1. Revise `git status` e `git diff --cached` para garantir que nenhum arquivo `.env*`, senha, chave privada, token ou dump sensível esteja preparado para commit.
2. Execute as validações disponíveis no projeto (ex.: `npm exec tsc -- --noEmit`, `npm run lint`, `npm run build` ou suíte de testes) após a última edição.
3. Antes de instalar, atualizar ou versionar qualquer skill, plugin ou servidor MCP de terceiros, execute primeiro uma varredura com a CLI do **NVIDIA SkillSpector** (via skill `skill-inspector`):
   - `skillspector scan "<caminho>" --no-llm --format json`
   - Inspecione manualmente qualquer achado `MEDIUM`, `HIGH` ou `CRITICAL` antes de prosseguir.
4. Ao lidar com bancos de dados (ex.: Supabase), nunca aplique migrations destrutivas em produção sem validar antes em homologação/local.

## 2. Pesquisa Autônoma na Internet

- Para documentação oficial, erros de biblioteca e consultas públicas simples, execute a busca web nativa diretamente sem pedir permissão prévia.
- Quando a busca/leitura padrão não retornar o conteúdo completo, ou quando a tarefa envolver GitHub, YouTube (legendas/transcrição), Reddit, X/Twitter, Bilibili, V2EX ou links específicos, utilize a CLI da skill `agent-reach` automaticamente sem exigir que o usuário digite o comando.
- Nunca faça ações de escrita (postar, comentar, curtir) nem solicite senhas do usuário.

## 3. Padronização ao Inicializar Projetos

Ao iniciar um projeto novo:

1. Identifique ou confirme rapidamente o perfil do projeto com o usuário antes de gerar código:
   - **Landing / Showcase / Animações 3D e Motion** (perfil VOT: React + Vite + GSAP + Lenis + Three.js + Canvas 2D + A11y Motion).
   - **Sistema Web / Painel Operacional / SaaS** (Next.js App Router + Tailwind + Supabase Auth/RLS/Realtime).
2. Ative a skill `project-blueprint` e siga a referência correspondente em `references/`.
