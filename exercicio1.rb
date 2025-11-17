puts "Digite uma lista de números separados por virgula (exemplo: 10, 20, 30, 40, 50)"
entrada = gets.chomp
lista_numeros = entrada.split(",")
numeros = lista_numeros.map(&:to_i)
dobrados = numeros.map do |n|
  n * 2
end 

puts "O array original é: #{numeros}"
puts "O array dobrado é: #{dobrados}"