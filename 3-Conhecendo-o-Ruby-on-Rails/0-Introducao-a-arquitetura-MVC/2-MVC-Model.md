# Camada: Model (O Cérebro)

O **Model** é a camada responsável pela lógica de dados e pelas regras de negócio da aplicação. No Ruby on Rails, ele serve como uma ponte entre o banco de dados e o restante do sistema.

## Responsabilidades Principais

-   **Abstração do Banco de Dados:** Representa as tabelas do banco como objetos Ruby (via Active Record).
-   **Validações:** Garante que apenas dados válidos sejam salvos (ex: presença de campos obrigatórios, formato de e-mail, unicidade).
-   **Associações:** Define relacionamentos entre diferentes modelos (ex: `has_many :comments`, `belongs_to :user`).
-   **Lógica de Negócio:** Contém os cálculos e processos específicos do domínio (ex: calcular o valor total de um pedido com impostos).

## Características no Rails

-   Os arquivos ficam em `app/models/`.
-   Geralmente herdam de `ApplicationRecord`.
-   Não deve lidar com a interface do usuário ou com o fluxo de navegação.

## Exemplo Prático

```ruby
class Product < ApplicationRecord
  validates :name, presence: true
  validates :price, numericality: { greater_than: 0 }

  def discounted_price(percentage)
    price * (1 - percentage / 100.0)
  end
end
```
