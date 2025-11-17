puts "Digite uma lista de numeros separados por virgula (exemplo: 1, 2, 3, 4, 5,)"
entrada = gets.chomp 
numeros = entrada.split(",").map(&:to_i)

puts "Digite um numero 'N:' "
n = gets.chomp.to_i

maior = numeros.find { |num| num > n } 

if maior 
    puts "O primeiro numero maior que #{n} é #{maior}"
else
    puts "Não foi encontrado nenhum maior que #{n}"
end



