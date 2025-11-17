preco = [100.00, 50.00, 80.00]
desconto = preco.map { |d| d - d * 0.1 }

puts "Preço sem desconto #{preco}"
puts "Preço com desconto #{desconto}"
