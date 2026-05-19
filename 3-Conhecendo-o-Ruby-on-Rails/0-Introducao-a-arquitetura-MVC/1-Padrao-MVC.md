# O Padrão MVC (Model-View-Controller)

O **MVC** é um padrão de arquitetura de software que separa uma aplicação em três componentes principais: o **Model**, a **View** e o **Controller**. Essa separação ajuda a gerenciar a complexidade no desenvolvimento de grandes aplicações, permitindo que os desenvolvedores foquem em uma parte da lógica por vez.

## Como o MVC funciona?

O objetivo principal do MVC é a **separação de interesses** (Separation of Concerns).

1.  **Model (Modelo):** Gerencia os dados e a lógica de negócio.
2.  **View (Visão):** Cuida da interface do usuário e da apresentação dos dados.
3.  **Controller (Controlador):** Atua como um intermediário, processando as requisições do usuário e coordenando o fluxo entre o Model e a View.

## O Ciclo de uma Requisição no Rails

No contexto do Ruby on Rails, o fluxo segue este caminho:

1.  O usuário interage com a interface (View) e envia uma requisição (ex: clica em um botão).
2.  O **Roteador** (Routes) envia a requisição para o **Controller** específico.
3.  O **Controller** pede dados ao **Model**.
4.  O **Model** busca os dados no banco de dados e os retorna ao Controller.
5.  O **Controller** envia esses dados para a **View**.
6.  A **View** renderiza a página final e a envia de volta para o navegador do usuário.

## Benefícios do MVC

-   **Organização:** Código mais limpo e fácil de manter.
-   **Reutilização:** Componentes podem ser reutilizados em diferentes partes da aplicação.
-   **Trabalho em Equipe:** Permite que desenvolvedores trabalhem em camadas diferentes simultaneamente (ex: um no design da View e outro na lógica do Model).
-   **Facilidade de Testes:** Como as responsabilidades são isoladas, é mais fácil testar cada parte individualmente.
