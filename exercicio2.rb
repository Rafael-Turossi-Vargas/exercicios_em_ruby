numeros = [10,-20,30,-40,50,-95]

positivos = numeros.select do |n|
n > 0
end

soma = positivos.sum

puts "Os números positivos são: #{positivos}"
puts "A soma dos números é: #{soma}"

