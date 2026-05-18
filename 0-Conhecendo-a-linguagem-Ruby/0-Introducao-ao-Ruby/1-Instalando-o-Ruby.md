# Instalando o Ruby

Existem diversas maneiras de instalar o Ruby, dependendo do seu sistema operacional e da sua necessidade (desenvolvimento pessoal, produção, etc.). A forma mais recomendada para desenvolvedores é utilizar um **gerenciador de versões**.

## 1. Gerenciadores de Versão (Recomendado)

Os gerenciadores de versão permitem que você instale múltiplas versões do Ruby no mesmo computador e alterne entre elas facilmente.

### rbenv (Linux e macOS)
O `rbenv` é leve e focado apenas em gerenciar as versões do Ruby.
1. Instale o rbenv via gerenciador de pacotes (ex: `brew install rbenv` no Mac ou `sudo apt install rbenv` no Ubuntu).
2. Configure o rbenv no seu shell (`rbenv init`).
3. Instale uma versão específica: `rbenv install 3.3.0`.
4. Defina como padrão: `rbenv global 3.3.0`.

### asdf (Multi-linguagem)
O `asdf` é excelente porque gerencia não só Ruby, mas também Node.js, Python, Elixir, etc.
1. Instale o plugin do Ruby: `asdf plugin add ruby`.
2. Instale a versão: `asdf install ruby 3.3.0`.
3. Defina a versão: `asdf global ruby 3.3.0`.

---

## 2. Instalação por Sistema Operacional

### Windows
A forma mais simples e robusta no Windows é o **RubyInstaller**.
1. Acesse [rubyinstaller.org](https://rubyinstaller.org/).
2. Baixe a versão recomendada (geralmente marcada com "WITHOUT DEVKIT" se você for iniciante, ou "WITH DEVKIT" para desenvolvimento profissional).
3. Durante a instalação, certifique-se de marcar a opção **"Add Ruby executables to your PATH"**.
4. Ao final, uma janela de terminal abrirá para instalar o MSYS2 (necessário para compilar bibliotecas); escolha a opção padrão.

### macOS
O macOS já vem com uma versão do Ruby pré-instalada, mas ela é para uso do sistema e costuma ser antiga. **Não a utilize para desenvolvimento.**
*   Use `Homebrew`: `brew install ruby`.
*   Ou use os gerenciadores mencionados acima (`rbenv` ou `asdf`).

### Linux (Ubuntu/Debian)
Você pode instalar via `apt`, mas a versão pode estar desatualizada:
```bash
sudo apt update
sudo apt install ruby-full
```
*Recomendação:* Prefira `rbenv` ou `asdf` para evitar problemas de permissão com `sudo gem install`.

---

## 3. Verificando a Instalação

Após instalar, abra o seu terminal (ou Prompt de Comando/PowerShell no Windows) e digite:

```bash
ruby -v
```

Você deverá ver uma saída semelhante a:
`ruby 3.3.0p0 (2023-12-25 revision 5124f9ac75) [x86_64-linux]`

Também é importante verificar se o **Gem** (gerenciador de pacotes do Ruby) foi instalado:

```bash
gem -v
```

## 4. O que é uma Gem?
Gems são bibliotecas ou programas escritos em Ruby que você pode instalar para estender as funcionalidades da sua aplicação. Por exemplo, para instalar o framework Rails, você usaria:
`gem install rails`
