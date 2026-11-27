---
name: canvas-ui
description: >-
  Guia para descoberta e instalação sob demanda de efeitos visuais WebGL/WebGPU e
  HTML-in-Canvas do Canvas UI (DavidHDev/canvas-ui) via shadcn CLI e servidor MCP
  (@canvas-ui). Use quando o usuário pedir efeitos de fluido, vidro, fogo, partículas,
  glitch, shaders sobre HTML real ou renderizadores de objetos 3D (Liquid, Glass,
  Shatter, Force Field, Chrome Object, Particle Scroll etc.) em projetos React,
  Vue, Svelte, Solid, Preact ou Vanilla TypeScript.
---

# Canvas UI (`@canvas-ui`)

Guia operacional para integrar efeitos visuais do [**DavidHDev/canvas-ui**](https://github.com/DavidHDev/canvas-ui) ([canvasui.dev](https://canvasui.dev)) em projetos frontend sem duplicar bibliotecas pesadas e respeitando a licença **MIT + Commons Clause**.

## 1. Arquitetura Global vs. Local

O Canvas UI opera em **duas camadas distintas**:

| Camada | Escopo | O que fica instalado |
|---|---|---|
| **CLI `shadcn` + Servidor MCP + Skill `canvas-ui`** | **Global** na máquina | Binário global `shadcn` (`npm install -g shadcn@4.23.1`), servidor MCP `shadcn` registrado na configuração global de MCP do agente (`mcp_config.json`) e esta skill no diretório global de skills do agente. |
| **Registry `components.json` + Código-fonte dos efeitos** | **Local** em cada projeto | Bloco `"registries"` em `components.json` e apenas os efeitos escolhidos em `components/canvasui/` (modelo *copy, do not install*). |

## 2. Pré-requisitos do Projeto Frontend

- Frameworks suportados: **React 19**, **Vue 3.5**, **Svelte 5**, **Solid 1.9**, **Preact 10** e **Vanilla TypeScript**.
- Garanta que o projeto possua `components.json` na raiz (caso contrário, inicialize com `shadcn init`) e registre o namespace `@canvas-ui` para que o servidor MCP `shadcn` consiga listar e buscar componentes no workspace:

```json
{
  "registries": {
    "@canvas-ui": "https://canvasui.dev/r/{name}.json"
  }
}
```

## 3. Descoberta e Instalação Sob Demanda

1. **Descobrir / inspecionar antes de instalar:**
   - Via **MCP `shadcn`** (quando conectado): usar `search_items_in_registries`, `list_items_in_registries` e `view_items_in_registries` no registry `@canvas-ui`.
   - Via **CLI global**: `shadcn view @canvas-ui/<componente>-<framework>`.
2. **Instalar no projeto atual:**
   - **WebGL (padrão — WebGL2 + GLSL, zero dependências extras exceto `three` nos object renderers):**
     ```bash
     shadcn add @canvas-ui/<componente>-<framework>
     ```
     Exemplo: `shadcn add @canvas-ui/liquid-react` ou `shadcn add @canvas-ui/chrome-object-react`.
   - **WebGPU (WGSL via `vgpu` — Chrome/Edge 113+, Safari 26+, Firefox 141+):**
     ```bash
     shadcn add @canvas-ui/<componente>-<framework>-webgpu
     ```
     Exemplo: `shadcn add @canvas-ui/liquid-react-webgpu`.
   - **Sufixos de framework:** `react`, `vue`, `svelte`, `solid`, `preact`, `vanilla`.
   - **Destino dos arquivos:** `components/canvasui/` (em Svelte: `src/lib/components/canvasui/`).

## 4. Catálogo de Efeitos (38 componentes × 6 frameworks × 2 renderizadores)

### Live HTML (HTML-in-Canvas — DOM real e interativo, Chrome 157+ nativo com fallback automático)
- **Fluid & Motion:** `liquid`, `ripple`, `cloth`, `droplets`, `bubble`, `displacement`
- **Fire & Energy:** `blaze`, `flame-wrap`, `force-field`, `laser`
- **Glass & Optics:** `glass`, `frost`, `magnify`, `bend`, `peel`, `clouds`
- **Retro & Glitch:** `vhs`, `glitch`, `retro-dither`, `decrypt-reveal`, `glyph-rain`
- **Particles & Structure:** `particle-reveal`, `particle-scroll`, `shatter`, `grid`, `hex-float`, `ascii-sweep`

### Universal (100% GPU em qualquer navegador moderno, sem depender de HTML-in-Canvas)
- **Cursor:** `asciify`
- **Surfaces:** `canvas`
- **Object Renderers (GLB/glTF, SVG ou imagem):** `glass-object`, `chrome-object`, `liquid-object`, `particle-object`, `ascii-object`, `dithered-object`, `ink-object`, `wireframe-object`, `topographic-object`

## 5. Cuidados Técnicos em Produção

- **Fallback e suporte:** efeitos *Universal* funcionam igualmente em todos os navegadores modernos; efeitos *Live HTML* requerem Chrome 157+ (ou flag `chrome://flags/#canvas-draw-element` / Origin Trial em versões anteriores) e aplicam fallback seguro nos demais navegadores e no Android.
- **CORS de mídia:** dentro de efeitos *Live HTML*, carregue imagens da mesma origem ou de hosts CORS usando `crossOrigin="anonymous"`.
- **Performance e Acessibilidade:** evite empilhar múltiplos efeitos *Live HTML* na mesma viewport e valide o comportamento com `prefers-reduced-motion: reduce`.

## 6. Regra de Licença (`MIT + Commons Clause`)

- Uso gratuito e liberado dentro de sites, landing pages e aplicativos próprios ou de clientes (inclusive comerciais).
- **Nunca** copie, redistribua ou versione os arquivos-fonte dos componentes do Canvas UI dentro de kits públicos, templates revendáveis ou bibliotecas de componentes. Instale sempre sob demanda a partir do registry oficial `@canvas-ui` diretamente no projeto final.
