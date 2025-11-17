numeros = [-9, 45, -73, -21, 48, 59, -1, 20, 27]

numeros_corrigidos = numeros.map do |n|
    if n < 0
        0
    else
        n
    end
end
puts "Array original #{numeros}"
puts "Array corrigido #{numeros_corrigidos}"