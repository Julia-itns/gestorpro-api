# GestorPRO API · Turma 06

A API que construímos juntos no curso Fullstack da Programa AI: fornecedores, produtos e login com JWT.
Este repositório é o **ponto de partida da aula de deploy** (Cap 15), para a turma inteira sair da mesma base.

- Java 21 · Spring Boot 4.1.1 · Spring Security 7 · PostgreSQL · JWT (jjwt 0.12.6)

## Como rodar

1. Clone o projeto:

   ```bash
   git clone https://github.com/kelsonvictr/gestorpro-api-turma06.git gestorpro-api
   ```

2. No DBeaver, crie um banco novo chamado **`gestorpro_deploy`** (separado do banco das aulas anteriores).
3. Confira usuário e senha do seu PostgreSQL em `src/main/resources/application.properties`.
4. Abra a pasta no IntelliJ e rode a classe `ApiApplication`. As tabelas são criadas sozinhas.
5. Abra `http://localhost:8080/produtos`. A resposta **401** é a certa: a API está no ar e trancada.

## Testar pelo Insomnia

Importe `insomnia/gestorpro-insomnia.json` e rode as requisições na ordem dos números.
Depois do login (1.2), o token é usado sozinho pelas outras.

## Rotas

| Método | Rota | Precisa de token? |
|---|---|---|
| POST | `/auth/registrar` | não |
| POST | `/auth/login` | não |
| GET | `/auth/eu` | sim |
| GET, POST | `/fornecedores` | sim |
| GET, PUT | `/fornecedores/{id}` | sim |
| GET, POST | `/produtos` | sim |
| GET, PUT, DELETE | `/produtos/{id}` | sim |
