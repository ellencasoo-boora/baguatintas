# Como publicar o calendario para aprovacao do cliente

## Melhor caminho sem custo

Use:

- Supabase Free: salva aprovacoes, reprovacoes e comentarios.
- Netlify, Vercel ou GitHub Pages: hospeda o `index.html` gratuitamente.

Minha recomendacao para esse HTML e Netlify, porque da para publicar arrastando a pasta no painel.

## 1. Criar o backend gratis no Supabase

1. Acesse https://supabase.com e crie um projeto gratuito.
2. Abra `SQL Editor`.
3. Cole e execute o conteudo do arquivo `supabase-setup.sql`.
4. Va em `Project Settings` > `API`.
5. Copie:
   - `Project URL`
   - `anon public key`

## 2. Colocar as chaves no HTML

Abra `index.html` e troque:

```js
const SUPABASE_URL = "COLE_SUA_URL_AQUI";
const SUPABASE_KEY = "COLE_SUA_CHAVE_ANON_AQUI";
```

Por:

```js
const SUPABASE_URL = "https://seu-projeto.supabase.co";
const SUPABASE_KEY = "sua-chave-anon-publica";
```

A chave `anon public` pode ficar no frontend. O que nao pode ir no HTML e a `service_role`.

## 3. Publicar no Netlify

1. Acesse https://app.netlify.com/drop.
2. Arraste a pasta `instagram`.
3. O Netlify vai gerar um link publico.
4. Envie esse link para o cliente.

Quando o cliente clicar em aprovar ou reprovar, a resposta sera salva no Supabase.

## 4. Ver em tempo real

Deixe o mesmo link aberto no seu computador. Quando o cliente aprovar ou reprovar, a tela atualiza sozinha porque o `index.html` escuta a tabela `aprovacoes` via Supabase Realtime.

## Observacao de seguranca

Esse modelo e perfeito para aprovacao simples por link. Como o link e publico, qualquer pessoa com o link consegue aprovar ou reprovar. Para uso profissional com senha, o proximo passo seria adicionar login por magic link no Supabase ou criar um link unico por cliente.
