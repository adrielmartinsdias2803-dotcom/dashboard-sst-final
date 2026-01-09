Objetivo
- Instruções rápidas para replicar este projeto (criar outro site igual).

Passos básicos
1. Clonar repositório
   git clone <repo-url>
   cd dashboard-sst

2. Instalar dependências
- Recomendado: pnpm
  npm i -g pnpm
  pnpm install
- Alternativa: npm
  npm install

3. Criar arquivo de ambiente
- Copie `.env.example` para `.env` e preencha os valores (DB, SharePoint/Azure AD).

4. Registrar app no Azure AD (para SharePoint/Graph)
- Portal Azure → App registrations → New registration
- Permissões (Application): `Sites.ReadWrite.All` (Microsoft Graph) e qualquer outra necessária
- Crie um client secret e copie `CLIENT_ID`, `TENANT_ID`, `CLIENT_SECRET`
- Configure `SHAREPOINT_SITE_NAME` conforme seu site (ex: `sites/mococa`)

5. Rodar checagens e testes
- Checagem TypeScript:
  pnpm run check
- Testes:
  pnpm test

6. Rodar em desenvolvimento
  pnpm run dev

7. Build/Produção
  pnpm run build
  pnpm run start

Observações sobre SharePoint
- O código usa Microsoft Graph para listar sites, drives e escrever em listas.
- Certifique-se de que a app registrada tenha permissões de Application (não só Delegated) e que um admin concedeu consent.

Ajuda adicional
- Se for replicar em outro servidor, crie um pipeline que execute `pnpm install`, `pnpm run build`, e defina variáveis de ambiente.
- Para debug do SharePoint, verifique logs em `server/sharepoint-aderencia.ts` e `server/sharepoint-sync.ts`.
