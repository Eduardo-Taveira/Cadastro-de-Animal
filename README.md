# Cadastro de Animais - Admin (versão local)

Admin completo (cadastros, listas, saída de animais, pessoas e solicitações), **sem login**.
Não inclui o Banco de Ração.

## O que precisa ter instalado
- Node.js 20 ou mais novo
- SQL Server (pode ser o Express) com login por usuário e senha habilitado e conexão TCP na porta 1433

## Passo a passo
1. **Criar o banco:** abra o arquivo `criar_banco.sql` no SSMS (ou Azure Data Studio) e execute tudo.
   Pelo terminal: `sqlcmd -S localhost -U sa -P SuaSenha -C -i criar_banco.sql`
2. **Configurar:** copie `.env.example` para `.env` e coloque a senha do seu SQL Server em `DB_PASSWORD` (se a senha tiver `#`, coloque entre aspas).
   (se o servidor for `localhost\SQLEXPRESS`, use `DB_SERVER=localhost\SQLEXPRESS`).
3. **Instalar:** `npm install`
4. **Subir a API** (terminal 1): `npm run server` → http://localhost:3010
5. **Subir o site** (terminal 2): `npm run dev` → http://localhost:3000/Admin

## Testar só a API
Abra o arquivo `teste.http` no VS Code com a extensão **REST Client** e clique em "Send Request" em cada `###` (listar, INSERT, buscar, alterar, excluir).

## Estrutura
- `app/Admin` - telas do Admin (Next.js)
- `Server` - API (Express + SQL Server)
- `criar_banco.sql` - cria o banco GESTAO_ANIMAL com todas as tabelas, vazio
- `teste.http` - requisições de teste da API

## Links do projeto original (Vercel)
- Aplicação: https://bem-estar-animal-votorantim.vercel.app
- API pública: https://bem-estar-animal-api.vercel.app
- Swagger: https://bem-estar-animal-api.vercel.app/docs
- Repositório: https://github.com/Eduardo-Taveira/Cadastro-de-Animal

Esta cópia é a versão local do cadastro; os links hospedados não foram alterados.

**Status da publicação:** documentação inicial publicada; código-fonte do pacote local ainda pendente de envio.
