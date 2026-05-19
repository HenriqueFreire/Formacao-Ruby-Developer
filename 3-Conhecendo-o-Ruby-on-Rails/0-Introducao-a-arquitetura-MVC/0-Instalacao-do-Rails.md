# Instalação do Ruby on Rails

O Ruby on Rails é um framework de desenvolvimento web escrito em Ruby. Para instalá-lo, siga os passos abaixo:

## 1. Pré-requisitos

Antes de instalar o Rails, você deve ter o Ruby instalado em seu sistema.

### Verifique o Ruby
```bash
ruby -v
```

## 2. Instalando o Rails

Com o Ruby instalado, você pode instalar a gem do Rails utilizando o comando `gem install`.

### Comando de Instalação
```bash
gem install rails
```

*Nota: Dependendo das permissões do seu sistema, você pode precisar usar `sudo`, mas é altamente recomendado o uso de um gerenciador de versões como `rbenv` ou `rvm` para evitar isso.*

## 3. Verificando a Instalação

Após o término da instalação, verifique se o Rails foi instalado corretamente:

```bash
rails -v
```
Isso deve retornar a versão atual do Rails, por exemplo: `Rails 7.1.x`.

## 4. Criando seu Primeiro Projeto

Para testar se tudo está funcionando perfeitamente, crie um novo projeto:

```bash
rails new meu_projeto
cd meu_projeto
rails server
```

Acesse `http://localhost:3000` no seu navegador para ver a página de boas-vindas do Rails.

---

## Dicas Adicionais

- **Gerenciadores de Versão:** Use `rbenv` ou `asdf` para gerenciar diferentes versões do Ruby e do Rails.
- **Banco de Dados:** Para projetos em produção, considere instalar o `PostgreSQL` ou `MySQL`.
- **Dependências de Sistema:** No Ubuntu/Debian, você pode precisar de:
  ```bash
  sudo apt-get install build-essential libssl-dev libreadline-dev zlib1g-dev
  ```
