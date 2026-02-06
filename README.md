# Agenda App

Aplicação web para gerenciamento de agendas, com foco em privacidade e controle de auditoria.

O sistema permite ao usuário criar agendas públicas e privadas, assim como acompanhar histórico de alterações. Desenvolvida como teste técnico utilizando Ruby on Rails 8


# Tecnologias utilizadas

-- Ruby 3.4.4
-- Rails 8
-- PostgreSQL 16
-- Devise - para autenticação de usuários
-- Pundit - autorização e controle de acesso (roles)
-- WillPaginate - paginação de registros
-- Bootstrap 5 - interface e layout
-- ActionText (Trix) - editor de texto rico
-- RSpec - para testes automatizados
-- Docker/Docker compose - ambiente de desenvolvimento


# Funcionalidades

- Autenticação de usuários (login e cadastro)
- Criação de agendas públicas e privadas
- Agendas presenciais ou remotas
- Preenchimento automático de endereço via CEP (ViaCep)
- Controle de acesso:
    - Usuário vê apenas suas agendas privadas
    - Qualquer usuário vê agendas públicas
    - Admin possui acesso ampliado
- Auditoria completa:
    - Criação, atualização e exclusão
    - Registro de quem fez a alteração e quando
    - Histórico legível para o usuário
    - Interface de auditoria dedicada para usuário admin
- Paginação da listagem de agendas
- Interface limpa e responsiva


# Perfis de usuário

    | Perfil | Permissões |
    |--------|------------|
    | Usuário comum | Criar, editar e excluir apenas suas agendas |
    | Admin | Visualizar agendas privadas de outros usuários e histórico completo |


# Internacionalização (i18n)

    O projeto utiliza pt-BR como idioma padrão, incluindo:

    - Mensagens do Devise
    - Datas e horários formatados
    - Labels e feedbacks da interface


# Segurança

    - Proteção contra CSRF habilitada
    - Escapamento automático de conteúdo (XSS)
    - Autorização centralizada via Pundit
    - Retorno 404 para recursos não autorizados


# Testes

    O projeto possui testes automatizados montado com RSpec, cobrindo:

    - Models
    - Policies
    - Requests (controle de acesso, visibilidade e segurança)
    - Auditoria de alterações

    Rodar os testes:

    ```bash
    bundle exec rspec
    ```



# Pré requisitos
    - Docker
    - DockerCompose

    Subir o ambiente:

    ```bash
    sudo docker compose up --build
    ``` 

    "A aplicação ficará disponível em: http://localhost:3000"

    Criar usuário admin (dev)

    # Entrando no console do container
    sudo docker compose exec web bin/rails c

    # Crie um admin:

    ```bash
    User.create!(
        email: "admin@local",
        password: "123456",
        password_confirmation: "123456",
        admin: true
    )
    ```

    #Seeds (opcional)

    ```bash
    sudo docker compose exec web bin/rails db:seed
    ```

# Autor
    Guilherme Melo Alves
    - Projeto desenvolvido para fins acadêmicos e demonstração técnica.
