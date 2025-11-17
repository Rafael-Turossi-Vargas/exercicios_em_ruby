nomes = ["Ana Paula", "Rafael", "Simone", "Paulo", "Vitorio"]
nomes_letras = nomes.select do |nome|
    nome.length > 5
end

puts "Nomes com mais de 5 letras #{nomes_letras}"
