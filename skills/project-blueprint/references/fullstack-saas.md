# Blueprint Fullstack SaaS — Painéis Operacionais e Tempo Real

Padrão complementar para sistemas web, dashboards administrativos e operações multi-usuário em tempo real.

## 1. Stack Base Recomendada

- **Framework:** Next.js (App Router) + React + TypeScript estrito (`strict: true`).
- **Estilização e UI:** Tailwind CSS com escalas tipográficas legíveis (`>= 12px` em badges e metadados, alvos de toque `>= 44px`), contraste claro e modais com altura controlada.
- **Backend / Realtime:** Supabase (`@supabase/supabase-js`, `@supabase/ssr`) com PostgreSQL, Row Level Security (RLS), Supabase Auth e Realtime (`postgres_changes` + `broadcast`).

## 2. Boas Práticas de Arquitetura e UX

- **Fonte única de verdade no banco:** evitar estado crítico preso em `localStorage`; persistir operações via camada `src/services/*` e tratar falhas restaurando snapshots otimistas quando necessário.
- **Concorrência segura:** agrupar atualizações em lote na mesma linha em uma única operação e usar IDs únicos (`crypto.randomUUID()`).
- **Confirmações explícitas:** substituir `window.confirm` / `alert` nativos por modal acessível (`role="alertdialog"`, `z-index` acima dos painéis) para exclusões, encerramentos e transferências.
- **Notificações não intrusivas:** posicionar avisos flutuantes no canto superior direito logo abaixo do `<header>`, compactos e sem empurrar o layout.
- **Separação de ambientes:** manter `.env.local` (homologação/local) separado de `.env.production.local` (nunca versionados) e aplicar migrations idempotentes primeiro em homologação.
