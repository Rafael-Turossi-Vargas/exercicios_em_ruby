puts "Digite uma lista de nomes separados por virgula (exemplo: João, Rafael, Daniel, Gabriel)"
entrada = gets.chomp

lista_nomes = entrada.split(",")
nomes = lista_nomes.map do |nome|
    nome.strip.capitalize
end

puts "lista de nomes: #{nomes}"



