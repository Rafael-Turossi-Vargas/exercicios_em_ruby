require 'json'
require 'csv'

# -------------------- CORES --------------------
def verde(t); "\e[32m#{t}\e[0m"; end
def vermelho(t); "\e[31m#{t}\e[0m"; end
def amarelo(t); "\e[33m#{t}\e[0m"; end
def azul(t); "\e[34m#{t}\e[0m"; end
def ciano(t); "\e[36m#{t}\e[0m"; end

# -------------------- ARQUIVO --------------------
ARQUIVO = "pessoas.json"

def salvar(pessoas)
  File.write(ARQUIVO, JSON.pretty_generate(pessoas))
end

def carregar
  File.exist?(ARQUIVO) ? JSON.parse(File.read(ARQUIVO), symbolize_names: true) : []
end

# -------------------- SENHA --------------------
SENHA = "1234"

def autenticar
  print amarelo("Digite a senha de acesso: ")
  senha = gets.chomp

  if senha != SENHA
    puts vermelho("Senha incorreta! Encerrando programa.")
    exit
  end

  puts verde("Acesso liberado!\n\n")
end

autenticar

# Carrega dados existentes
pessoas = carregar

# -------------------- FUNÇÕES --------------------

def cadastrar(pessoas)
  puts azul("\n--- Cadastro de Pessoa ---")

  nome = ""
  loop do
    print "Nome: "
    nome = gets.chomp.strip
    break unless nome.empty?
    puts vermelho("O nome não pode ficar vazio.")
  end

  idade = nil
  loop do
    print "Idade: "
    idade = gets.chomp.to_i
    break if idade > 0
    puts vermelho("Idade inválida. Digite um número maior que 0.")
  end

  print "Cidade: "
  cidade = gets.chomp.strip

  pessoa = { nome: nome, idade: idade, cidade: cidade }
  pessoas << pessoa

  puts verde("Pessoa cadastrada com sucesso!")
end


def listar(pessoas)
  puts azul("\n--- Lista de Pessoas ---")

  if pessoas.empty?
    puts amarelo("Nenhuma pessoa cadastrada.")
    return
  end

  pessoas.each_with_index do |p, i|
    puts "#{i+1}. #{p[:nome]} (#{p[:idade]} anos) - #{p[:cidade]}"
  end
end


def buscar(pessoas)
  print amarelo("Digite parte do nome, idade ou cidade: ")
  termo = gets.chomp.downcase

  resultados = pessoas.select do |p|
    p[:nome].downcase.include?(termo) ||
    p[:cidade].downcase.include?(termo) ||
    p[:idade].to_s == termo
  end

  if resultados.empty?
    puts vermelho("Nenhum resultado encontrado.")
  else
    puts azul("\n--- Resultados ---")
    resultados.each do |p|
      puts "#{p[:nome]} - #{p[:idade]} anos - #{p[:cidade]}"
    end
  end
end


def editar(pessoas)
  listar(pessoas)
  return if pessoas.empty?

  print amarelo("\nDigite o número da pessoa que deseja editar: ")
  indice = gets.chomp.to_i - 1

  if pessoas[indice].nil?
    puts vermelho("Número inválido!")
    return
  end

  pessoa = pessoas[indice]

  puts azul("\n--- Editar Pessoa ---")
  print "Novo nome (ENTER para manter: #{pessoa[:nome]}): "
  nome = gets.chomp
  pessoa[:nome] = nome unless nome.empty?

  print "Nova idade (ENTER para manter: #{pessoa[:idade]}): "
  idade = gets.chomp
  pessoa[:idade] = idade.to_i unless idade.empty?

  print "Nova cidade (ENTER para manter: #{pessoa[:cidade]}): "
  cidade = gets.chomp
  pessoa[:cidade] = cidade unless cidade.empty?

  puts verde("Registro atualizado com sucesso!")
end


def remover(pessoas)
  listar(pessoas)
  return if pessoas.empty?

  print vermelho("\nDigite o número da pessoa que deseja remover: ")
  indice = gets.chomp.to_i - 1

  if pessoas[indice].nil?
    puts vermelho("Número inválido!")
    return
  end

  removido = pessoas.delete_at(indice)
  puts verde("Pessoa removida: #{removido[:nome]}")
end



def ordenar(pessoas)
  puts azul("\nOrdenar por:")
  puts "1 - Nome"
  puts "2 - Idade"
  puts "3 - Cidade"
  print "Escolha: "

  opcao = gets.chomp.to_i

  case opcao
  when 1
    pessoas.sort_by! { |p| p[:nome].downcase }
  when 2
    pessoas.sort_by! { |p| p[:idade] }
  when 3
    pessoas.sort_by! { |p| p[:cidade].downcase }
  else
    puts vermelho("Opção inválida!")
    return
  end

  puts verde("Lista ordenada com sucesso!")
end


def exportar_csv(pessoas)
  return puts vermelho("Nenhum dado para exportar.") if pessoas.empty?

  CSV.open("pessoas.csv", "w") do |csv|
    csv << ["Nome", "Idade", "Cidade"]
    pessoas.each do |p|
      csv << [p[:nome], p[:idade], p[:cidade]]
    end
  end

  puts verde("Arquivo pessoas.csv criado com sucesso!")
end

# -------------------- MENU PRINCIPAL --------------------

loop do
  puts "\n" + ciano("=== MENU ===")
  puts "1 - Cadastrar pessoa"
  puts "2 - Listar pessoas"
  puts "3 - Buscar pessoa"
  puts "4 - Editar pessoa"
  puts "5 - Remover pessoa"
  puts "6 - Ordenar lista"
  puts "7 - Exportar CSV"
  puts vermelho("8 - Sair")
  print "Escolha uma opção: "

  opcao = gets.chomp.to_i

  case opcao
  when 1 then cadastrar(pessoas); salvar(pessoas)
  when 2 then listar(pessoas)
  when 3 then buscar(pessoas)
  when 4 then editar(pessoas); salvar(pessoas)
  when 5 then remover(pessoas); salvar(pessoas)
  when 6 then ordenar(pessoas); salvar(pessoas)
  when 7 then exportar_csv(pessoas)
  when 8
    puts amarelo("Saindo e salvando...")
    salvar(pessoas)
    break
  else
    puts vermelho("Opção inválida! Tente novamente.")
  end
end
