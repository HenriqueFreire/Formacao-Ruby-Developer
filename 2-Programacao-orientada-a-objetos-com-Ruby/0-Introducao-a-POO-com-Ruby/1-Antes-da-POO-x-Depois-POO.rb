# ==============================================================================
# Comparativo: Antes da POO (Estruturado) vs. Depois da POO (Orientado a Objetos)
# ==============================================================================
# Vamos imaginar o sistema de um banco. Precisamos gerenciar contas e realizar saques.
# ==============================================================================

# ------------------------------------------------------------------------------
# 1. ANTES DA POO (Abordagem Estruturada/Procedural)
# ------------------------------------------------------------------------------
# Na programação estruturada, os dados (variáveis) e a lógica (funções) 
# costumam estar separados. Se o sistema cresce, fica difícil saber qual 
# função mexe em qual dado.

puts "--- ABORDAGEM ESTRUTURADA ---"

# Dados da conta 1
conta1_titular = "Henrique"
conta1_saldo = 1000.0

# Função para sacar (precisa receber os dados de fora)
def sacar_estruturado(saldo, valor)
  if saldo >= valor
    saldo -= valor
    puts "Saque realizado com sucesso!"
    return saldo
  else
    puts "Saldo insuficiente."
    return saldo
  end
end

# Para realizar o saque, temos que passar o saldo e atualizar manualmente
conta1_saldo = sacar_estruturado(conta1_saldo, 200.0)
puts "Titular: #{conta1_titular} | Saldo Atual: #{conta1_saldo}"

# PROBLEMAS:
# - E se tivermos 1000 contas? Teríamos que criar milhares de variáveis soltas.
# - Qualquer parte do programa pode alterar 'conta1_saldo' acidentalmente.
# - A lógica está "longe" dos dados.


# ------------------------------------------------------------------------------
# 2. DEPOIS DA POO (Abordagem Orientada a Objetos)
# ------------------------------------------------------------------------------
# Na POO, agrupamos os dados (atributos) e a lógica (métodos) dentro de uma 
# unidade chamada Objeto. O objeto "sabe" como cuidar de si mesmo.

puts "\n--- ABORDAGEM POO ---"

class ContaBancaria
  attr_reader :titular, :saldo # Permite ler, mas não alterar o saldo diretamente de fora

  def initialize(titular, saldo_inicial)
    @titular = titular
    @saldo = saldo_inicial
  end

  def sacar(valor)
    if @saldo >= valor
      @saldo -= valor
      puts "Saque de R$#{valor} realizado para #{@titular}."
    else
      puts "Saldo insuficiente para #{@titular}."
    end
  end

  def exibir_extrato
    puts "Titular: #{@titular} | Saldo Atual: R$#{@saldo}"
  end
end

# Agora, criar 1000 contas é fácil e organizado
conta_poo = ContaBancaria.new("Henrique", 1000.0)

# O objeto "conta_poo" gerencia seu próprio saldo
conta_poo.sacar(200.0)
conta_poo.exibir_extrato

# VANTAGENS:
# - Encapsulamento: Ninguém altera o @saldo sem passar pelo método 'sacar'.
# - Organização: Tudo que diz respeito à conta está dentro da classe ContaBancaria.
# - Escalabilidade: Podemos criar instâncias infinitas com o mesmo comportamento.

# ==============================================================================
# CONCLUSÃO:
# A POO não é apenas sobre "escrever mais código", mas sobre como organizar 
# a complexidade. Enquanto a Programação Estruturada foca em "COMO FAZER" (passos),
# a POO foca em "QUEM FAZ" (objetos e suas responsabilidades).
# ==============================================================================
