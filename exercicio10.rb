numeros = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
quadrados = numeros.map { |numero| numero **2}
pares = quadrados.select do |numero|
    numero % 2 == 0    
end

soma = pares.reduce(:+)

puts "Array original #{numeros}"
puts "Array Quadrados #{quadrados}"
puts "Array apenas numeros pares #{pares}"
puts "Array de soma #{soma}"
