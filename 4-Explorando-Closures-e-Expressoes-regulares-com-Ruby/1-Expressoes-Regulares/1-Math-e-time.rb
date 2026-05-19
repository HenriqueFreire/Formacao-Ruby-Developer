# Math e Time em Ruby
#
# Ruby oferece bibliotecas integradas poderosas para lidar com operações 
# matemáticas complexas e manipulação de datas e horários.

# --- 1. MÓDULO MATH ---
# O módulo Math contém métodos para funções trigonométricas e transcendentais.
# Como é um módulo, você acessa seus métodos diretamente via Math.metodo.

# Raiz Quadrada (sqrt)
puts "Raiz quadrada de 64: #{Math.sqrt(64)}"

# Logaritmos
puts "Logaritmo de 100 na base 10: #{Math.log10(100)}"

# Seno, Cosseno (trabalham com radianos)
puts "Seno de 90 graus (PI/2): #{Math.sin(Math::PI / 2)}"

# Constantes Matemáticas
puts "Valor de PI: #{Math::PI}"
puts "Valor de E (base neperiana): #{Math::E}"

# --- 2. CLASSE TIME ---
# A classe Time é usada para representar datas e horas.

# Obter a hora atual
agora = Time.now
puts "Agora é: #{agora}"

# Criar uma data específica (Ano, Mês, Dia, Hora, Minuto, Segundo)
natal = Time.new(2026, 12, 25)
puts "Natal de 2026: #{natal}"

# Acessando componentes da data
puts "Ano: #{agora.year}"
puts "Mês: #{agora.month}"
puts "Dia: #{agora.day}"
puts "Dia da semana (0-6): #{agora.wday}" # 0 é Domingo

# Formatação de Datas (strftime)
# %d: dia, %m: mês, %Y: ano, %H: hora, %M: minuto
puts "Data formatada: #{agora.strftime('%d/%m/%Y %H:%M')}"

# Operações com Tempo (em segundos)
amanha = agora + (60 * 60 * 24) # Soma 24 horas em segundos
puts "Amanhã será: #{amanha}"

# Comparações
puts "O Natal já passou?" if natal < agora

# Resumo:
# - Math: Use para cálculos científicos, trigonometria e constantes.
# - Time: Use para registrar momentos, prazos e formatar datas para o usuário.
# - Para manipulações de datas mais complexas (calendários), estude também a classe 'Date'.
