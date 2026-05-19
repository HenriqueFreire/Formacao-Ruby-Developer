# Camada: Controller (O Maestro)

O **Controller** é o intermediário entre o Model e a View. Ele processa as entradas do usuário, decide quais dados buscar e qual interface exibir em resposta.

## Responsabilidades Principais

-   **Processamento de Requisições:** Interpreta os parâmetros enviados pelo navegador (via URL ou formulários).
-   **Orquestração:** Chama os métodos necessários no Model para realizar ações (criar, editar, excluir, buscar).
-   **Preparação de Dados:** Define variáveis de instância (iniciadas com `@`) que estarão disponíveis para a View.
-   **Redirecionamento:** Decide se deve renderizar uma página ou redirecionar o usuário para outra URL.

## Características no Rails

-   Os arquivos ficam em `app/controllers/`.
-   Geralmente herdam de `ApplicationController`.
-   As ações do controlador (métodos como `index`, `show`, `new`) correspondem às rotas da aplicação.

## Exemplo Prático

```ruby
class ProductsController < ApplicationController
  def index
    @products = Product.all # Busca todos os produtos via Model
  end

  def show
    @product = Product.find(params[:id]) # Busca um produto específico
  end
end
```
