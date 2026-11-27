# Blueprint VOT — Animações 3D, WebGL, Canvas 2D e Motion UI

Padrão técnico consolidado a partir do projeto **Vision Orbital Tech (VOT)** para landing pages e aplicações interativas de alto impacto visual com foco em 60fps e acessibilidade.

## 1. Stack e Code Splitting (`package.json` + `vite.config.js`)

- **React (`^18.3.1`) + Vite (`^6.0.7`):** base de componentes e empacotamento.
- **Code splitting manual em `vite.config.js`** (`build.rollupOptions.output.manualChunks`):
  - `motion`: `gsap`, `lenis`
  - `webgl`: `three`
  - `vendor`: `react`, `react-dom`
- **Bibliotecas padrão:**
  - `gsap` (`^3.12.7`) + `gsap/ScrollTrigger` — coreografias de entrada e triggers por scroll.
  - `lenis` (`^1.1.20`) — rolagem suave inercial controlada por script.
  - `three` (`^0.172.0`) — renderização 3D em tempo real via WebGL.
  - `lucide-react` (`^0.475.0`) — ícones vetoriais SVG integrados aos palcos animados e UI.

## 2. Coreografia de Scroll e Timeline (GSAP + Lenis)

- **Sincronização Lenis ↔ GSAP Ticker:**
  - Instanciar `new Lenis({ lerp: 0.085, smoothWheel: true })`.
  - Acoplar ao loop do GSAP com `gsap.ticker.add((time) => lenis.raf(time * 1000))` e `gsap.ticker.lagSmoothing(0)`.
  - Conectar `lenis.on('scroll', ...)` ao `ScrollTrigger.update()`.
  - Usar `lenis.scrollTo(...)` para âncoras suaves e `lenis.stop()` / `lenis.start()` ao abrir/fechar modais.
- **Timeline e Preloader:**
  - `gsap.timeline()` animando contador numérico (`000%` → `100%`, `power2.inOut`) e saída de cortina (`yPercent: -100`, `power4.inOut`).
- **Typography Reveal & Scroll Reveals:**
  - Sempre encapsular em `gsap.context()` dentro do `useEffect` e executar `ctx.revert()` no cleanup do React.
  - Máscara tipográfica (`overflow: hidden`) + `gsap.fromTo()` com `stagger` e `clearProps: 'transform'` para revelar títulos palavra por palavra.
  - `gsap.utils.toArray()` + `ScrollTrigger` (`start: 'top 80%'` / `'top 84%'`) para cards e seções, chamando `ScrollTrigger.refresh()` após layout dinâmico.

## 3. Cena 3D em Tempo Real (Three.js / WebGL)

- **Renderer & Tone Mapping:**
  - `new THREE.WebGLRenderer({ antialias: true, alpha: true, powerPreference: 'high-performance' })`
  - `renderer.setPixelRatio(Math.min(window.devicePixelRatio || 1, 2))`
  - `renderer.toneMapping = THREE.ACESFilmicToneMapping`
- **Reflexos PBR Procedurais (`PMREMGenerator`):**
  - Construir cena de estúdio em código com softboxes (`PlaneGeometry` + `MeshBasicMaterial`) e gerar o ambiente via `THREE.PMREMGenerator` aplicado em `scene.environment`.
- **Geometrias e Materiais Físicos:**
  - Geometrias: `LatheGeometry` (aro chanfrado), `TorusGeometry` (anéis orbitais), `CylinderGeometry` (núcleo), `SphereGeometry` parcial (lente/domo curvo), `ExtrudeGeometry` com `bevelEnabled` (elementos 3D chanfrados), `CatmullRomCurve3` + `TubeGeometry` com `vertexColors` (rastros em degradê) e `InstancedMesh` (ex.: 48 marcadores orbitais).
  - Materiais: `MeshStandardMaterial` e `MeshPhysicalMaterial` (`metalness`, `roughness`, `clearcoat`, `clearcoatRoughness`, `reflectivity`, `envMapIntensity`) + `THREE.AdditiveBlending` onde aplicável.
- **Atmosfera, Sprites e Iluminação Dinâmica:**
  - Partículas 3D com `THREE.Points` + `BufferGeometry`.
  - Glow radial procedural via `THREE.CanvasTexture` + `THREE.Sprite`.
  - `AmbientLight`, `DirectionalLight` e `PointLight` seguindo o cursor com suavização/lerp (`pointermove`) e inclinação sutil vinculada ao scroll.
- **Câmera Responsiva e Ciclo de Vida:**
  - `PerspectiveCamera` recalculada dinamicamente por aspecto via `ResizeObserver`.
  - Pausa automática em segundo plano com `document.hidden` (`visibilitychange`).
  - Limpeza explícita de geometrias, materiais, texturas, PMREM e renderer com `.dispose()` no unmount.

## 4. Gráficos Ambientais em HTML5 Canvas 2D

- Canvas em tela cheia (`getContext('2d')`) ajustado para telas Retina com `ctx.setTransform(dpr, 0, 0, dpr, 0, 0)` mantendo `dpr <= 2`.
- Loop `requestAnimationFrame` desenhando gradientes radiais (`createRadialGradient`), elipses/órbitas (`ctx.ellipse`, `ctx.arc`) e partículas flutuantes com paralaxe vinculada a `window.scrollY`.

## 5. Demonstrações Animadas em UI, CSS Keyframes e Microinterações

- **Palco vetorial proporcional (`ScaledStageFrame`):**
  - Stage fixo `800×500` (`16:10`) escalado em tempo real via `ResizeObserver` + `useLayoutEffect` com `transform: scale(...)` e `transform-origin: top left` — evitando vídeos `.mp4` ou `.gif` pesados para simular interfaces (landing responsiva, fluxos de chat e dashboards).
- **CSS `@keyframes` acelerados por GPU:**
  - Animar exclusivamente `transform: translate3d(...)`, `scale(...)`, `opacity` e `will-change: transform`, sincronizando múltiplos elementos por porcentagem do ciclo.
  - Curvas recomendadas: `cubic-bezier(0.45, 0.05, 0.55, 0.95)` e `cubic-bezier(0.16, 1, 0.3, 1)`.
- **Microinterações CSS/SVG:**
  - Botão CTA com efeito *flip text* (`overflow: hidden` + `translateY(-50%)`).
  - SVG com `strokeDasharray` + rotação contínua, `backdrop-filter: blur(...)` e transições CSS suaves.

## 6. Acessibilidade e Performance em Motion

- **Suporte nativo a movimento reduzido:**
  - CSS: `@media (prefers-reduced-motion: reduce)` desativando loops contínuos e fixando um estado final legível das demonstrações.
  - JS (Three.js / Canvas): checar `window.matchMedia('(prefers-reduced-motion: reduce)').matches` e renderizar um frame estático limpo sem iniciar o loop contínuo de `requestAnimationFrame`.
- **Prevenção de regressões de layout:**
  - Usar `overflow-x: clip` nos containers de animação e priorizar `transform`/`opacity` em vez de animar `top`, `left`, `width` ou `height`.

## 7. Camada Opcional de Efeitos Shader / HTML-in-Canvas (`canvas-ui`)

- Quando o projeto precisar de efeitos de fluido, vidro, fogo, partículas sobre HTML real ou renderizadores de objetos 3D prontos (ex.: `Liquid`, `Glass`, `ChromeObject`, `Shatter`, `ForceField`), ative a skill **`canvas-ui`**.
- Instale apenas os componentes desejados sob demanda dentro do projeto via registry `@canvas-ui` (`shadcn add @canvas-ui/<componente>-react` ou sufixo `-webgpu`), mantendo `components.json` configurado localmente para o servidor MCP `shadcn`.
- Respeite a licença **MIT + Commons Clause** (uso livre em aplicações/sites finais; nunca redistribuir os componentes como kit ou template público).
