            # language: pt

            Funcionalidade: Login no Hub de Leitura

            Contexto:
            Dado que estou na página de login

            Esquema do Cenário: Login com perfis validos
            Quando eu informo o email "<email>" e a senha "<senha>"
            E clico no botão de login
            Então devo ver "<resultado>"

            Exemplos:
            | email                | senha    | resultado       |
            | usuario@teste.com    | user123  | dashboard       |
            | admin@biblioteca.com | admin123 | admin-dashboard |


            Esquema do Cenário: Login com perfis invalidos
            Quando eu informo o email "<email>" e a senha "<senha>"
            E clico no botão de login
            Então devo validar mensagem "<mensagem>"

            Exemplos:
            | email              | senha  | mensagem                           |
            | invalido@email.com | 123456 | Email ou senha incorretos.         |
            |                    | 123456 | Por favor, insira um email válido. |
            | usuario@email.com  |        | Senha é obrigatória                |
