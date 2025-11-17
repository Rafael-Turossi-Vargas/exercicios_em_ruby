numeros = [20, 59, 47, 40, 23, 22, 13, 2022, 74, 2424542]
contar_numeros = numeros.count { |n| n.even? }
puts "Existem #{contar_numeros} pares"
