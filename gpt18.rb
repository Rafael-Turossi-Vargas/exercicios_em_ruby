puts "Digite 3 nomes"
nomes = []

3.times do
    nome = gets.chomp
    nomes << nome  
end

puts "Voce digitou os seguintes nomes: #{nomes.join(", ")}"

