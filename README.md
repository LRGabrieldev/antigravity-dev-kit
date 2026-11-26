<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./assets/banner-dark.svg" />
  <source media="(prefers-color-scheme: light)" srcset="./assets/banner-light.svg" />
  <img alt="Antigravity Dev Kit — Rules, Skills, Segurança Pré-Git e Pesquisa Autônoma" src="./assets/banner-dark.svg" width="100%" />
</picture>

<br /><br />

<a href="#1-repositórios-e-ferramentas-base"><img src="https://img.shields.io/badge/uv-Python%20Tooling-DE5FE9?style=for-the-badge&logo=astral&logoColor=white&labelColor=111218" alt="uv" /></a>
<a href="https://github.com/Panniantong/Agent-Reach"><img src="https://img.shields.io/badge/Agent%20Reach-v1.6.1-22C55E?style=for-the-badge&logo=python&logoColor=white&labelColor=111218" alt="Agent Reach" /></a>
<a href="https://github.com/NVIDIA/SkillSpector"><img src="https://img.shields.io/badge/NVIDIA%20SkillSpector-v2.13.7-76B900?style=for-the-badge&logo=nvidia&logoColor=white&labelColor=111218" alt="NVIDIA SkillSpector" /></a>
<a href="#4-conteúdo-completo-das-rules-e-skillsmd"><img src="https://img.shields.io/badge/Blueprint-VOT%203D%20%26%20SaaS-FF6B00?style=for-the-badge&logo=react&logoColor=white&labelColor=111218" alt="VOT 3D and SaaS Blueprint" /></a>
<a href="./LICENSE"><img src="https://img.shields.io/badge/License-Apache--2.0-D83831?style=for-the-badge&labelColor=111218" alt="License Apache-2.0" /></a>

</div>

<br />

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./assets/divider-dark.svg" />
  <source media="(prefers-color-scheme: light)" srcset="./assets/divider-light.svg" />
  <img alt="" src="./assets/divider-dark.svg" width="100%" />
</picture>

## Objetivo do Repositório

Este repositório documenta e empacota todo o processo prático para padronizar agentes de código (**Antigravity IDE / Antigravity 2.0**, **Claude Code**, **Codex**, **Gemini CLI**) desde a primeira linha de comando até o `git push` final:

1. **Inicialização padronizada de projetos:** o agente identifica o perfil do projeto (ex.: Landing 3D/Motion no padrão **VOT** ou Sistema Web Fullstack) e já estrutura dependências, divisão de bundles, animações a 60fps e acessibilidade.
2. **Pesquisa autônoma na internet sem digitar comandos manuais:** o agente combina busca web nativa com o CLI do **Agent Reach** para ler documentação, GitHub, legendas do YouTube, Reddit, X, V2EX e páginas difíceis automaticamente.
3. **Segurança obrigatória antes de qualquer Git ou instalação externa:** toda adição de skill, plugin ou servidor MCP passa pelo scanner **NVIDIA SkillSpector**, além de revisão obrigatória de segredos, tipagem e build antes de `commit`/`push`.
4. **Instalação clara nos dois modos:** ensina exatamente o que instalar **globalmente** (para funcionar em qualquer projeto da máquina) e o que instalar **localmente** dentro de um repositório específico (para compartilhar e versionar com o time).

---

## 1. Repositórios e Ferramentas Base

Estes são os repositórios oficiais utilizados para montar toda a engrenagem:

| Repositório / Projeto | Papel no Fluxo | Instalação / Origem | Licença |
|---|---|---|---|
| [**astral-sh/uv**](https://github.com/astral-sh/uv) | Gerenciador ultrarrápido de pacotes e ferramentas CLI em Python (substitui `pipx` e isola ambientes) | `astral.sh/uv` | Apache-2.0 / MIT |
| [**Panniantong/Agent-Reach**](https://github.com/Panniantong/Agent-Reach) ([Docs EN](https://github.com/Panniantong/Agent-Reach/blob/main/docs/README_en.md)) | Dá ao agente leitura multi-plataforma sem taxas de API (GitHub, YouTube, Bilibili, V2EX, web + canais opcionais com login isolado) | **Somente via GitHub Release** *(nunca via PyPI)* | MIT |
| [**NVIDIA/SkillSpector**](https://github.com/NVIDIA/SkillSpector) | Scanner de segurança com 71 padrões em 17 categorias (prompt injection, exfiltração, AST, YARA, OSV.dev, MCP tool poisoning) + skill `skill-inspector` | GitHub oficial (`skillspector[mcp]`) | Apache-2.0 |
| [**lemomo-ai/lemo-opuscar**](https://github.com/lemomo-ai/lemo-opuscar) | Referência estudada de biblioteca de estilos visuais e motion gerados 100% via código para agentes | GitHub *(referência opcional)* | Ver repo original |

> [!WARNING]
> **Importante sobre o Agent Reach:** segundo a documentação oficial do projeto, o pacote chamado `agent-reach` no PyPI **não** pertence ao repositório oficial. Sempre instale pela URL do release no GitHub indicada abaixo.

---

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./assets/divider-dark.svg" />
  <source media="(prefers-color-scheme: light)" srcset="./assets/divider-light.svg" />
  <img alt="" src="./assets/divider-dark.svg" width="100%" />
</picture>

## 2. Como Funciona: Global vs. Local

O Antigravity (e agentes compatíveis com o padrão [agentskills.io](https://agentskills.io)) separa **Rules** (sempre ativas), **Skills** (carregadas sob demanda via *Progressive Disclosure*) e **Binários CLI** (executáveis instalados na máquina).

```mermaid
flowchart TB
    U["Prompt do Usuário no Projeto"] --> G["Rules Sempre Ativas<br/>(Global ~/.gemini/config/rules ou Local .agents/rules)"]
    G --> |"Precisa de info externa"| R["skill: agent-reach<br/>CLI global em ~/.local/bin/agent-reach"]
    G --> |"Novo projeto / UI / 3D"| B["skill: project-blueprint<br/>Carrega só o references/*.md necessário"]
    B --> VOT["references/vot-motion-3d.md<br/>React + Vite + GSAP + Lenis + Three.js + Canvas 2D"]
    B --> SAAS["references/fullstack-saas.md<br/>Next.js + Tailwind + Supabase Auth/RLS/Realtime"]
    G --> |"Antes de Git ou Skill externa"| S["skill: skill-inspector<br/>CLI global skillspector scan + checklist pré-Git"]
    S --> |"score & revisão manual OK"| GIT["git commit / git push seguro"]
```

### Comparativo: O que fica Global vs. O que fica Local

| Componente | Escopo **Global** (toda a máquina) | Escopo **Local** (somente um projeto) | Objetivo |
|---|---|---|---|
| **Executáveis (`uv`, `agent-reach`, `skillspector`)** | `~/.local/bin/` *(no `PATH` do usuário)* | *(Não precisa duplicar por projeto; opcionalmente usa-se `.venv` se desenvolver neles)* | Estar disponível em qualquer terminal e qualquer pasta |
| **Tools e sessões do Agent Reach** | `~/.agent-reach/` | *(Usa a instalação global da máquina)* | Evitar baixar `yt-dlp`, `bili-cli` e caches em todo repo |
| **Rules globais (`fluxo-padrao.md`)** | `~/.gemini/config/rules/` | `.agents/rules/` ou `GEMINI.md` na raiz do projeto | Regras locais sobrescrevem/complementam regras da máquina e vão para o Git do time |
| **Skills (`project-blueprint`, `skill-inspector`, `agent-reach`)** | `~/.gemini/config/skills/` *(e `~/.agents/skills/` para outros agentes)* | `.agents/skills/` na raiz do projeto | Global: você usa em todo projeto novo. Local: qualquer dev/agente que clonar o repo herda a skill |

> [!TIP]
> **Precedência no Antigravity:** configurações **locais do projeto** (`.agents/`) têm prioridade sobre configurações **globais** (`~/.gemini/config/`). Se um projeto específico precisar de regras ou stack diferentes, basta criar `.agents/` dentro dele sem afetar o restante da máquina.

---

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./assets/divider-dark.svg" />
  <source media="(prefers-color-scheme: light)" srcset="./assets/divider-light.svg" />
  <img alt="" src="./assets/divider-dark.svg" width="100%" />
</picture>

## 3. Guia Completo de Instalação

### Pré-requisitos
- **Python 3.12 ou 3.13** *(o `yara-python` usado pelo `NVIDIA SkillSpector` possui wheels pré-compilados para Python 3.12/3.13; versões 3.14+ podem exigir compilação C local)*
- **Git** instalado no `PATH`

---

### Cenário A — Instalação Global (Recomendado para usar em qualquer projeto)

#### A1. Automática no Windows (PowerShell)
```powershell
git clone https://github.com/LRGabrieldev/antigravity-dev-kit.git
cd antigravity-dev-kit
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

#### A2. Passo a passo manual (Windows PowerShell)
```powershell
# 1. Instalar uv e adicionar ao PATH da sessão
powershell -ExecutionPolicy ByPass -c "irm https://astral.sh/uv/install.ps1 | iex"
$env:PATH = "$HOME\.local\bin;" + $env:PATH
uv tool update-shell

# 2. Instalar Agent Reach (release oficial do GitHub) e configurar canais padrão
uv tool install --upgrade https://github.com/Panniantong/Agent-Reach/releases/latest/download/agent-reach.zip
agent-reach version
agent-reach setup

# 3. Instalar NVIDIA SkillSpector com extra MCP (Python 3.12 ou 3.13)
uv tool install --upgrade --python 3.12 "skillspector[mcp] @ git+https://github.com/NVIDIA/skillspector.git"
skillspector --version

# 4. Copiar rules e skills deste repositório para o diretório global do Antigravity
New-Item -ItemType Directory -Force -Path "$HOME\.gemini\config\rules", "$HOME\.gemini\config\skills" | Out-Null
Copy-Item .\rules\* "$HOME\.gemini\config\rules\" -Recurse -Force
Copy-Item .\skills\* "$HOME\.gemini\config\skills\" -Recurse -Force

# 5. Vincular a skill do Agent Reach no Antigravity global
agent-reach skill link "$HOME\.gemini\config\skills"
```

#### A3. Passo a passo manual (macOS / Linux)
```bash
# 1. Instalar uv
curl -LsSf https://astral.sh/uv/install.sh | sh
export PATH="$HOME/.local/bin:$PATH"
uv tool update-shell

# 2. Instalar Agent Reach (release oficial) e executar setup
uv tool install --upgrade https://github.com/Panniantong/Agent-Reach/releases/latest/download/agent-reach.zip
agent-reach setup

# 3. Instalar NVIDIA SkillSpector com suporte a MCP
uv tool install --upgrade --python 3.12 'skillspector[mcp] @ git+https://github.com/NVIDIA/skillspector.git'

# 4. Copiar rules e skills para a pasta global do Antigravity
mkdir -p ~/.gemini/config/rules ~/.gemini/config/skills
cp -r ./rules/* ~/.gemini/config/rules/
cp -r ./skills/* ~/.gemini/config/skills/

# 5. Vincular a skill do Agent Reach
agent-reach skill link ~/.gemini/config/skills
```

---

### Cenário B — Instalação Local no Projeto (`.agents/` versionável no Git)

Use quando quiser que **um repositório específico** carregue essas regras e skills automaticamente para qualquer pessoa/agente que abrir aquele projeto — mantendo o ambiente de terceiros sincronizado pelo Git.

> Os executáveis (`uv`, `agent-reach`, `skillspector`) continuam instalados na máquina uma única vez (passo 1–3 acima). O que muda é **onde ficam as rules e skills** (`<raiz-do-projeto>/.agents/`).

#### B1. Via script (Windows)
```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1 -Scope Local -TargetDir "C:\caminho\do\meu-projeto"
```

#### B2. Via terminal manual (Windows / macOS / Linux)
Na raiz do projeto que vai receber as skills:

```powershell
# Windows (PowerShell)
New-Item -ItemType Directory -Force -Path ".agents\rules", ".agents\skills" | Out-Null
Copy-Item "C:\caminho\do\antigravity-dev-kit\rules\*" ".agents\rules\" -Recurse -Force
Copy-Item "C:\caminho\do\antigravity-dev-kit\skills\*" ".agents\skills\" -Recurse -Force
agent-reach skill link ".\.agents\skills"
```

```bash
# macOS / Linux
mkdir -p .agents/rules .agents/skills
cp -r /caminho/do/antigravity-dev-kit/rules/* .agents/rules/
cp -r /caminho/do/antigravity-dev-kit/skills/* .agents/skills/
agent-reach skill link ./.agents/skills
```

> [!NOTE]
> Se o seu projeto já usa `npm`, lembre-se de que `.agents/` contém apenas Markdown de instruções para o agente — não entra no build de produção do Vite/Next.js. Ainda assim, vale manter os artefatos de runtime temporários fora do repo.

---

### Verificação Pós-Instalação
```bash
uv tool list
agent-reach doctor
agent-reach check github
agent-reach check web
skillspector scan ~/.gemini/config/skills/project-blueprint --no-llm --format json
```
*(No Windows com PowerShell, para `project-blueprint` local, use `.agents\skills\project-blueprint` ou `$HOME\.gemini\config\skills\project-blueprint` — e omita `--output`, pois no Windows o CLI bloqueia escrita direta com `--output`.)*

---

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./assets/divider-dark.svg" />
  <source media="(prefers-color-scheme: light)" srcset="./assets/divider-light.svg" />
  <img alt="" src="./assets/divider-dark.svg" width="100%" />
</picture>

## 4. Conteúdo Completo das Rules e `SKILL.md`

Abaixo estão documentados todos os arquivos que compõem o fluxo (e que também acompanham este repositório nas pastas [`rules/`](./rules) e [`skills/`](./skills)).

### 4.1. Regra Global — [`rules/fluxo-padrao.md`](./rules/fluxo-padrao.md)
*Objetivo:* garantir que **nenhum** commit/push saia sem checagem de segredos/build/skills, que pesquisas externas rodem de forma autônoma e que novos projetos comecem com stack definida.

<details>
<summary>Ver conteúdo completo de <code>rules/fluxo-padrao.md</code></summary>

```markdown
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
```

</details>

---

### 4.2. Skill Principal — [`skills/project-blueprint/SKILL.md`](./skills/project-blueprint/SKILL.md)
*Objetivo:* padronizar a escolha de stack ao inicializar projetos sem desperdiçar janela de contexto — carregando apenas o arquivo de `references/` correspondente ao projeto atual.

<details>
<summary>Ver conteúdo completo de <code>skills/project-blueprint/SKILL.md</code></summary>

```markdown
---
name: project-blueprint
description: >-
  Padroniza a inicialização de projetos, escolha de stack, animações 3D/WebGL e
  checklists de segurança pré-Git (react, vite, gsap, gsap-scrolltrigger, lenis,
  smooth-scroll, threejs, webgl, pbr, pmrem, shaders, additive-blending,
  html5-canvas-2d, svg-animation, lucide-react, css-keyframes, microinteractions,
  resize-observer-stage, responsive-motion, prefers-reduced-motion, a11y-motion,
  60fps-gpu-animations, nextjs, supabase). Use sempre ao inicializar novos projetos
  ou implementar interfaces com animações 3D, WebGL, Canvas e scroll coreografado.
---

# Project Blueprint

Guia modular para inicializar projetos com arquitetura previsível, alta qualidade visual e portões de segurança antes de versionar no Git.

## Quando Ativar

- Ao iniciar um projeto do zero ("criar projeto", "inicializar app", "nova landing", "novo sistema").
- Ao definir stack e build com React, Vite, GSAP, Lenis, Three.js, WebGL, Canvas 2D ou Next.js + Supabase.
- Ao revisar requisitos de acessibilidade em movimento (`prefers-reduced-motion`) e performance a 60fps.
- Antes de fechar entregas e realizar commits/pushes com checklist de segurança.

## Roteiro de Execução

1. **Pesquisa prévia (quando necessário):**
   - Consultar documentações e referências via busca web nativa ou `agent-reach` quando houver integrações externas ou APIs recentes.

2. **Selecionar o perfil do projeto:**

   | Tipo de Projeto | Perfil | Referência a carregar |
   |---|---|---|
   | Landing page, site institucional, portfólio, experiência 3D/interativa | **VOT 3D & Motion** | [references/vot-motion-3d.md](references/vot-motion-3d.md) |
   | Sistema operacional, painel administrativo, dashboard CRUD ou tempo real | **Fullstack SaaS** | [references/fullstack-saas.md](references/fullstack-saas.md) |
   | Qualquer repositório antes de commit/push ou instalação externa | **Checklist de Segurança** | [references/security-checklist.md](references/security-checklist.md) |

3. **Aplicar o blueprint escolhido:**
   - Leia apenas o arquivo de `references/` necessário para o perfil atual.
   - Estruture o `package.json`, `vite.config.js` / `next.config.*` e `.gitignore` desde o primeiro commit.

4. **Portão de qualidade e segurança antes do Git:**
   - Siga [references/security-checklist.md](references/security-checklist.md) e acione a skill `skill-inspector` caso adicione skills, plugins ou MCPs externos.
```

</details>

<details>
<summary>Ver referências modulares carregadas sob demanda (<code>vot-motion-3d.md</code>, <code>fullstack-saas.md</code> e <code>security-checklist.md</code>)</summary>

#### `references/vot-motion-3d.md` — Levantamento Técnico Completo (VOT)
- **Stack (`package.json`) & Code Splitting (`vite.config.js`):**
  - `react` (`^18.3.1`) + `vite` (`^6.0.7`) com `manualChunks` separando `motion` (`gsap`, `lenis`), `webgl` (`three`) e `vendor` (`react`, `react-dom`).
  - `gsap` (`^3.12.7`) + `gsap/ScrollTrigger`, `lenis` (`^1.1.20`), `three` (`^0.172.0`), `lucide-react` (`^0.475.0`).
- **Coreografia de Scroll e Timeline:**
  - `new Lenis({ lerp: 0.085, smoothWheel: true })` sincronizado com `gsap.ticker.add((time) => lenis.raf(time * 1000))` e `gsap.ticker.lagSmoothing(0)`.
  - `lenis.on('scroll', ...)` atualizando `ScrollTrigger.update()`, `lenis.scrollTo(...)` e `lenis.stop()` / `lenis.start()` em modais.
  - Preloader com `gsap.timeline()` (`000%` → `100%`, `power2.inOut`) + cortina (`yPercent: -100`, `power4.inOut`).
  - `gsap.context()` + `ctx.revert()` no cleanup do React; máscara tipográfica (`overflow: hidden`) + `gsap.fromTo()` com `stagger` e `clearProps: 'transform'`; `gsap.utils.toArray()` + `ScrollTrigger` (`start: 'top 80%'` / `'top 84%'`) e `ScrollTrigger.refresh()`.
- **Cena 3D em Tempo Real (Three.js / WebGL):**
  - `WebGLRenderer({ antialias: true, alpha: true, powerPreference: 'high-performance' })`, `setPixelRatio(Math.min(window.devicePixelRatio || 1, 2))`, `THREE.ACESFilmicToneMapping`.
  - Reflexos PBR procedurais via `THREE.PMREMGenerator` e softboxes (`PlaneGeometry` + `MeshBasicMaterial`) em `scene.environment`.
  - `LatheGeometry`, `TorusGeometry`, `CylinderGeometry`, `SphereGeometry` parcial, `ExtrudeGeometry` (`bevelEnabled`), `CatmullRomCurve3` + `TubeGeometry` (`vertexColors`), `InstancedMesh` (marcadores orbitais), `MeshStandardMaterial` / `MeshPhysicalMaterial` (`metalness`, `roughness`, `clearcoat`, `clearcoatRoughness`, `reflectivity`, `envMapIntensity`) e `THREE.AdditiveBlending`.
  - `THREE.Points` + `BufferGeometry`, glow via `THREE.CanvasTexture` + `THREE.Sprite`, luzes dinâmicas seguindo cursor com lerp (`pointermove`) e inclinação sutil vinculada ao scroll.
  - `PerspectiveCamera` recalculada via `ResizeObserver`, pausa automática com `document.hidden` (`visibilitychange`) e `.dispose()`.
- **Canvas 2D Ambiental:**
  - Tela cheia com `ctx.setTransform(dpr, 0, 0, dpr, 0, 0)` (`dpr <= 2`), gradientes radiais (`createRadialGradient`), `ctx.ellipse`, `ctx.arc` e paralaxe com `window.scrollY`.
- **Demonstrações em UI & Microinterações:**
  - `ScaledStageFrame`: palco fixo `800×500` (`16:10`) escalado via `ResizeObserver` + `useLayoutEffect` usando `transform: scale(...)` (`transform-origin: top left`) sem vídeos `.mp4` / `.gif`.
  - CSS `@keyframes` com `transform: translate3d(...)`, `scale(...)`, `opacity`, `will-change: transform`, curvas `cubic-bezier(0.45, 0.05, 0.55, 0.95)` e `cubic-bezier(0.16, 1, 0.3, 1)`, flip text em CTAs (`translateY(-50%)`), SVG `strokeDasharray` + `backdrop-filter: blur(...)`.
- **Acessibilidade e Performance:**
  - `@media (prefers-reduced-motion: reduce)` no CSS + `window.matchMedia('(prefers-reduced-motion: reduce)').matches` em JS (frame estático sem loop contínuo), `overflow-x: clip`, evitar animar `top`/`left`/`width`/`height`.

#### `references/fullstack-saas.md`
- Next.js (App Router) + React + TypeScript (`strict: true`) + Tailwind CSS + Supabase (PostgreSQL, Auth, RLS, Realtime).
- Fonte única de verdade no banco via camada `services/`, rollback otimista, `crypto.randomUUID()`, modais acessíveis (`role="alertdialog"`), toasts compactos abaixo do header e separação estrita entre homologação e produção.

#### `references/security-checklist.md`
- Revisão de `.gitignore` e `git diff --cached` sem `.env*`, senhas, chaves ou SQL destrutivo.
- Typecheck, lint e build após última edição.
- Auditoria obrigatória com `skillspector scan` antes de aceitar skills, plugins ou servidores MCP.

</details>

---

### 4.3. Skill de Auditoria — [`skills/skill-inspector/SKILL.md`](./skills/skill-inspector/SKILL.md)
*Origem:* [`NVIDIA/SkillSpector`](https://github.com/NVIDIA/SkillSpector/blob/main/skills/skill-inspector/SKILL.md) (Apache-2.0).  
*Objetivo:* fazer o agente rodar `skillspector scan <alvo> --no-llm --format json` e inspecionar manualmente o código-fonte de qualquer skill ou servidor MCP suspeito/externo antes de emitir o veredito (`APPROVE`, `CAUTION` ou `REJECT`).

> Veja o conteúdo completo diretamente em [`skills/skill-inspector/SKILL.md`](./skills/skill-inspector/SKILL.md).

---

### 4.4. Skill de Pesquisa Web — `agent-reach`
*Origem:* [`Panniantong/Agent-Reach`](https://github.com/Panniantong/Agent-Reach) (MIT).  
*Objetivo:* permitir que o agente leia conteúdos que falham na busca simples (GitHub detalhado, legendas/transcrições de YouTube, Bilibili, V2EX e páginas dinâmicas), além de canais opcionais sob demanda (`reddit`, `linkedin`, `xiaohongshu`, `twitter`, `facebook`, `instagram`, `xueqiu`, `boss`, `xiaoyuzhou`).

> **Por que o `SKILL.md` do Agent Reach não vem copiado manualmente aqui?**  
> Porque o próprio instalador oficial (`agent-reach setup` + `agent-reach skill link`) baixa a versão mais recente da skill correspondente à CLI instalada e vincula automaticamente em `~/.gemini/config/skills/agent-reach/SKILL.md` (Global) ou `.agents/skills/agent-reach/SKILL.md` (Local).

---

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./assets/divider-dark.svg" />
  <source media="(prefers-color-scheme: light)" srcset="./assets/divider-light.svg" />
  <img alt="" src="./assets/divider-dark.svg" width="100%" />
</picture>

## 5. Como Utilizar no Dia a Dia

1. **Abra uma nova conversa** após instalar para o agente carregar a lista atualizada de rules e skills.
2. **Ativação automática por contexto** ou chamando explicitamente pelo nome:
   - *"Inicie uma landing page 3D interativa usando `project-blueprint`."*
   - *"Use a skill `agent-reach` para extrair as legendas deste vídeo do YouTube."*
   - *"Use `skill-inspector` para auditar esta skill antes de instalar."*
3. **Comandos úteis no terminal:**
   ```bash
   # Verificar saúde dos canais do Agent Reach
   agent-reach doctor

   # Adicionar um canal opcional (ex.: reddit ou twitter)
   agent-reach add reddit

   # Auditar uma skill local antes de instalar (sem custo de LLM)
   skillspector scan ./caminho-da-skill --no-llm --format json
   ```

---

## Segurança e Boas Práticas

- **Nunca versione arquivos `.env*`**, chaves privadas, tokens do GitHub/Supabase ou dumps de banco de dados.
- **Nunca instale `agent-reach` via PyPI** (`pip install agent-reach`) — use exclusivamente o release do GitHub oficial.
- Se utilizar uma regra pessoal de permissões automáticas de terminal (ex.: auto-execução sem confirmação), mantenha esse arquivo apenas localmente em `~/.gemini/config/rules/` fora de repositórios públicos.

---

<div align="center">
  <sub>Mantido por <a href="https://github.com/LRGabrieldev">LRGabrieldev</a> · Licença <a href="./LICENSE">Apache-2.0</a> · Créditos de terceiros em <a href="./THIRD_PARTY_NOTICES.md">THIRD_PARTY_NOTICES.md</a></sub>
</div>
