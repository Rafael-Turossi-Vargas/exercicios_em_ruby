numeros = [1,2,3,4,5,6,7,8,9,10]
pares = []
impares = []

numeros.each do |numero| 
    if numero % 2 == 0 
        pares << numero
    else
        impares << numero
    end
end

puts "numeros pares #{pares}"
puts "Numeros impares #{impares}"
