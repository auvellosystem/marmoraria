# Marmoraria Virtual 3D

Galpão 3D navegável + estoque de chapas (galeria, busca, painel admin, histórico).

## Publicar no GitHub Pages
1. Crie um repositório e envie `index.html`, `config.js`, `supabase.sql` e este `README.md`.
2. Settings → Pages → Branch `main` / pasta `/ (root)` → Save.
3. O site fica em `https://SEU-USUARIO.github.io/NOME-DO-REPO/`.

Sem configurar nada, o site já abre em **modo local** (dados só no navegador de quem usa).

## Banco de dados (para os dados ficarem salvos e compartilhados)
1. Crie um projeto grátis em supabase.com.
2. SQL Editor → cole o conteúdo de `supabase.sql` → Run.
3. Authentication → Users → **Add user** (e-mail + senha do administrador).
4. **Authentication → Sign In / Providers → desative "Allow new users to sign up"** (importante: senão qualquer pessoa consegue criar conta e editar o estoque).
5. Project Settings → API: copie a *Project URL* e a chave *anon public* para o `config.js`.
6. Envie o `config.js` atualizado ao GitHub.

Qualquer pessoa só consulta; o administrador clica em **Entrar (admin)** para cadastrar, editar e enviar fotos.
