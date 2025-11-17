valores = [1, nil, false, 2, nil, false, 3, nil, false, 4, nil, false, 5]
valores = valores.compact
valores = valores.reject { |v| v == false}

puts "Valor final: #{valores}"