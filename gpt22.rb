puts "Digite uma frase"
entrada = gets.chomp
palavras = entrada.split

resposta = {}

palavras.each do |palavra|
    if resposta[palavra]
        resposta[palavra] += 1
    else
        resposta[palavra] = 1
    end
end

resposta.each do |palavra, quantidade|
    puts "#{palavra}: #{quantidade}:"
end


