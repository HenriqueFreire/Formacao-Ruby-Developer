# Camada: View (A Interface)

A **View** é a camada de apresentação, responsável por gerar a interface com a qual o usuário interage. No Rails, ela transforma dados brutos em uma representação visual (geralmente HTML).

## Responsabilidades Principais

-   **Exibição de Dados:** Formata e apresenta as informações vindas do Controller.
-   **Interação com o Usuário:** Contém os formulários, botões e links que permitem ao usuário enviar comandos.
-   **Lógica de Apresentação:** Utiliza estruturas simples (como loops e condicionais) apenas para decidir *como* os dados aparecem (ex: colorir uma linha se o estoque estiver baixo).

## Características no Rails

-   Os arquivos ficam em `app/views/` e costumam ter a extensão `.html.erb`.
-   **ERB (Embedded Ruby):** Permite inserir código Ruby dentro do HTML usando as tags `<% %>` (executa código) e `<%= %>` (imprime o resultado).
-   Utiliza **Partials** (`_nome.html.erb`) para reutilizar pedaços de interface.

## Exemplo Prático (index.html.erb)

```erb
<h1>Lista de Produtos</h1>

<ul>
  <% @products.each do |product| %>
    <li><%= product.name %> - <%= number_to_currency(product.price) %></li>
  <% end %>
</ul>
```
