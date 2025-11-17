palavras = ["A", "mãe", "da", "Ana", "trabalha", "fazendo", "açai"]

palavras_filtradas = palavras.select do |palavra|
    palavra.length >= 5
end

puts "Array original: #{palavras}"
puts "Array filtrado: #{palavras_filtradas}"
