numeros = [-1, 39, -97, -45, 45, 31, -76, -99]

if numeros.any? { |n| n < 0 }
    puts "Existem numeros negativos"
else
    puts "Não existem numeros negativos"
end

