# Sementes Manã — Gerador e Gestão de Lotes

Aplicação web para montar e validar códigos de lote, consultar histórico, gerar etiquetas e folhetos PDF e administrar registros.

## O que foi atualizado

- Ações **Editar** e **Excluir** no histórico, com confirmação para exclusão.
- Edição e exclusão dos lotes compartilhados no banco remoto.
- Login por e-mail e senha do Supabase.
- Persistência compartilhada: os registros do banco ficam disponíveis para todos os usuários autorizados.
- Mensagens de erro mais claras na geração dos PDFs.
- Verificação de disponibilidade da biblioteca PDF e tolerância a campos opcionais do modelo de etiqueta.
- Mantidos os arquivos originais `assets/etiqueta.pdf` e `assets/folheto.pdf`.

## Importante: ativar o banco compartilhado

O projeto original usa GitHub Pages, que publica arquivos estáticos e não oferece banco de dados gravável. `localStorage` salva apenas no navegador atual. Para que **todos os usuários** vejam as mesmas alterações, esta versão usa Supabase como banco compartilhado.

1. Crie um projeto em [Supabase](https://supabase.com/).
2. No painel do Supabase, abra **SQL Editor**, cole e execute todo o conteúdo de `SUPABASE_SETUP.sql`. O script cria a tabela, ativa políticas para usuários autenticados e importa os registros históricos do arquivo fornecido.
3. Em **Authentication → Users**, crie um usuário para cada pessoa que terá acesso. A política permite que usuários autenticados leiam, cadastrem, editem e excluam lotes.
4. Em **Project Settings → API**, copie a **Project URL** e a chave **anon/public**.
5. No `index.html`, substitua:
   - `COLE_A_URL_DO_SEU_PROJETO` pela Project URL;
   - `COLE_A_CHAVE_ANON_PUBLICA` pela chave anon/public.
6. Publique os arquivos atualizados no repositório GitHub. O workflow existente publica pelo GitHub Pages.
7. Cada pessoa entra no sistema com seu e-mail e senha. Depois do login, cadastros, edições e exclusões são sincronizados no banco para todos.

**Não coloque a chave `service_role` no HTML.** Somente a chave pública anon é usada no navegador; a segurança é aplicada pelas políticas RLS e pelo login.

## Histórico importado

O script SQL importa os registros existentes de `data/lotes-base.local.json` para a tabela compartilhada. Depois da importação, esses registros passam a aparecer como lotes do banco e podem ser editados ou excluídos pelo histórico.

O arquivo histórico local continua no pacote como cópia de referência. O sistema publicado não deve depender dele para sincronização.

## Etiqueta e folheto

Os modelos originais são preservados. A geração é feita no navegador usando PDF-Lib carregada pelo CDN. É necessário acesso à internet para carregar essa biblioteca. Se houver falha, o sistema agora mostra a mensagem técnica retornada para facilitar o diagnóstico.

## Executar localmente

Como a aplicação carrega os modelos PDF e a biblioteca externa, execute em um servidor HTTP:

```bash
python -m http.server 8000
```

Acesse `http://localhost:8000`.

## Publicar no GitHub Pages

Envie os arquivos para a branch `main`. O workflow `.github/workflows/pages.yml` publica automaticamente após o push.

## Segurança e operação

- Apenas usuários autenticados no Supabase podem acessar os dados.
- Todos os usuários autenticados têm permissão de editar e excluir qualquer lote. Crie contas apenas para pessoas autorizadas.
- A exclusão exige confirmação na interface.
- Faça backup periódico da tabela `public.lotes` no Supabase.
- O projeto não inclui credenciais do Supabase; elas precisam ser configuradas conforme os passos acima.
