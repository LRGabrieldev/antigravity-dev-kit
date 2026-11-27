---
name: project-blueprint
description: >-
  Padroniza a inicialização de projetos, escolha de stack, animações 3D/WebGL e
  checklists de segurança pré-Git (react, vite, gsap, gsap-scrolltrigger, lenis,
  smooth-scroll, threejs, webgl, webgpu, html-in-canvas, canvas-ui, shadcn, pbr,
  pmrem, shaders, additive-blending, html5-canvas-2d, svg-animation, lucide-react,
  css-keyframes, microinteractions, resize-observer-stage, responsive-motion,
  prefers-reduced-motion, a11y-motion, 60fps-gpu-animations, nextjs, supabase).
  Use sempre ao inicializar novos projetos ou implementar interfaces com animações
  3D, WebGL/WebGPU, Canvas e scroll coreografado.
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
   | Efeitos WebGL/WebGPU sobre HTML real ou objetos 3D prontos | **Canvas UI (`@canvas-ui`)** | Ativar skill `canvas-ui` (instalação sob demanda via `shadcn` CLI / MCP) |
   | Sistema operacional, painel administrativo, dashboard CRUD ou tempo real | **Fullstack SaaS** | [references/fullstack-saas.md](references/fullstack-saas.md) |
   | Qualquer repositório antes de commit/push ou instalação externa | **Checklist de Segurança** | [references/security-checklist.md](references/security-checklist.md) |

3. **Aplicar o blueprint escolhido:**
   - Leia apenas o arquivo de `references/` necessário para o perfil atual.
   - Estruture o `package.json`, `vite.config.js` / `next.config.*` e `.gitignore` desde o primeiro commit.

4. **Portão de qualidade e segurança antes do Git:**
   - Siga [references/security-checklist.md](references/security-checklist.md) e acione a skill `skill-inspector` caso adicione skills, plugins ou MCPs externos.
