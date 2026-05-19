{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  nativeBuildInputs = with pkgs; [
    ruby_3_3
    sqlite
    libyaml
    zlib
    pkg-config
    # Dependências para compilar gems nativas
    stdenv.cc
  ];

  shellHook = ''
    echo "💎 Ambiente Ruby on Rails (Nix) carregado!"
    
    # Configura o caminho das Gems para uma pasta local do projeto
    # Isso evita problemas de permissão e mantém o sistema limpo
    export GEM_HOME="$PWD/.gems"
    export PATH="$GEM_HOME/bin:$PATH"
    
    echo "Ruby versão: $(ruby -v)"
    
    if ! command -v rails &> /dev/null; then
      echo "➤ Rails não detectado localmente. Instalando gem 'rails'..."
      gem install rails --no-document
    fi

    echo "--------------------------------------------------------"
    echo "Comando útil:"
    echo "  rails s           - Inicia o servidor"
    echo "--------------------------------------------------------"
  '';
}
