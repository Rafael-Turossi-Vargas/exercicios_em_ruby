produtos = {}

4.times do 
    puts "Digite um produto"
    nome = gets.chomp

    puts "Digite o preço"
    preco = gets.chomp.to_f

    produtos[nome] = preco
    total = produtos.values.sum
    puts "O total é: %.2f" % total
end




