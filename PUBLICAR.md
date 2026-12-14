# PUBLICAR — Novo Olimpo (novoolimpo.github.io)

Site: **https://novoolimpo.github.io** · Repo: `novoolimpo/novoolimpo.github.io` (branch `main`, raiz do repo = site).

Portfólio **audiovisual** da produtora: músicas/clipes (seções Sobre, Portfólio, Produtos), rádio, drumkit e — desde 14/12/2026 — a seção **`#novo247`** (clothing: a vestimenta/marca novo247, com selo "DROP EM BREVE" até chegarem fotos, tabela de tamanhos e links de compra).

## Publicar alterações

Dê dois cliques em **`PUBLISH.bat` → opção 1** (commit + push). O GitHub Pages atualiza em ~1 minuto. Cada publicação vira um commit — esse é o controle de versão do site.

- Opção 2 **Sincronizar**: `fetch` + `pull --rebase` (use se editou o site em outro lugar/GitHub web).
- Opção 3 **Estado**: `git status` + últimos commits.
- Linha de comando: `PUBLISH.bat publicar` · `PUBLISH.bat publicar "sua mensagem"` · `PUBLISH.bat sincronizar` · `PUBLISH.bat estado`.

O `.bat` se recusa a publicar se o GitHub tiver commits que esta cópia não tem (ele manda sincronizar primeiro) — nada do que está no ar é sobrescrito por acidente.

## Estado em 14/12/2026

- Esta pasta foi copiada do site publicado e conferida **byte a byte** contra `origin/main` (idêntica antes das edições de 14/12/2026): o histórico do GitHub foi preservado — o primeiro commit novo é só da seção novo247 + este `.bat`.
- Identidade git é **local ao repo** (`Novo Olimpo <185932384+novoolimpo@users.noreply.github.com>`); o `.bat` a reaplica se faltar.
- Pendência conhecida (pré-existente, não mexi): `config.json` aponta a rádio para uma URL temporária `trycloudflare.com` — quando o túnel cair, a rádio mostra "Offline" e o `baseUrl` precisa ser atualizado.
