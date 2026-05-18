# Ruby IRB (Interactive Ruby)

O **IRB** (Interactive Ruby) é um Shell Interativo para o Ruby. Ele permite que você execute comandos Ruby diretamente no seu terminal e veja o resultado instantaneamente, sem a necessidade de criar um arquivo `.rb`.

É uma ferramenta indispensável para aprender a linguagem, testar pequenos trechos de código ou depurar lógica de programação.

## Como iniciar o IRB

Basta abrir o seu terminal e digitar:

```bash
irb
```

Você verá um prompt parecido com este:
`irb(main):001:0>`

A partir daqui, qualquer código Ruby que você digitar será executado assim que você pressionar **Enter**.

## Exemplos de Uso

### Operações Matemáticas
```ruby
irb(main):001:0> 10 + 5
=> 15
irb(main):002:0> 2 ** 3
=> 8
```

### Manipulação de Strings
```ruby
irb(main):003:0> nome = "Ruby"
=> "Ruby"
irb(main):004:0> "Olá, " + nome
=> "Olá, Ruby"
irb(main):005:0> nome.reverse
=> "ybuR"
```

### Verificação de Métodos
O IRB é ótimo para descobrir o que você pode fazer com um objeto:
```ruby
irb(main):006:0> "texto".methods.sort
=> [:!, :!=, :!~, :<, :<=, :<=>, :==, :===, :=~, :>, :>=, ...]
```

## Principais Benefícios

1.  **Feedback Instantâneo:** Você sabe imediatamente se o seu código funciona.
2.  **Exploração:** Ótimo para testar métodos de novas bibliotecas (Gems).
3.  **Prototipagem:** Escreva e valide a lógica antes de movê-la para o projeto principal.
4.  **Auto-completar:** Nas versões modernas do Ruby, o IRB possui auto-complete (pressione **Tab**).

## Comandos Úteis dentro do IRB

*   `exit` ou `quit` (ou pressione `Ctrl + D`): Sai do IRB e volta para o terminal.
*   `help`: Acessa a documentação do Ruby dentro do shell.
*   `_` (underscore): No IRB, o caractere `_` armazena o resultado da última expressão executada.
    ```ruby
    irb(main):001:0> 5 + 5
    => 10
    irb(main):002:0> _ * 2
    => 20
    ```

## Alternativas ao IRB
Embora o IRB seja o padrão que vem com o Ruby, existe uma alternativa muito popular chamada **Pry**. O Pry oferece recursos avançados como visualização de código-fonte de métodos e navegação em estados de objetos.
