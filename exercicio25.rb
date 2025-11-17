itens = []

loop do
  puts "\nEscolha uma opção:"
  puts "1 - Adicionar item"
  puts "2 - Listar itens"
  puts "3 - Remover item"
  puts "4 - Sair"
  opcao = gets.chomp 

  if opcao == "1"
    puts "Digite o nome do item:"
    nome = gets.chomp
    itens << nome
    puts "#{nome} foi adicionado!"

  elsif opcao == "2"
    if itens.empty?
      puts "Nenhum item cadastrado."
    else
      puts "Itens cadastrados:"
      itens.each do |item|
        puts "- #{item}"
      end
    end

  elsif opcao == "3"
    puts "Digite o nome do item que deseja remover:"
    nome = gets.chomp
    if itens.delete(nome)
      puts "#{nome} foi removido!"
    else
      puts "Item não encontrado."
    end

  elsif opcao == "4"
    puts "Saindo..."
    break

  else
    puts "Opção inválida! Tente novamente."
  end
end
