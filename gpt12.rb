puts "Digite uma lista de palavras separadas por virgula (exemplo: Hoje, eu, limpei, a, casa)"
entrada = gets.chomp
palavras = entrada.split(",").map(&:strip)

puts "Digite uma letra:"
letra = gets.chomp

contador = 0

palavras.each do |palavra|
    if palavra.downcase.start_with?(letra.downcase)
        contador += 1
    end
end

puts "Números de palavras que começam com a letra: #{letra} : #{contador}"
