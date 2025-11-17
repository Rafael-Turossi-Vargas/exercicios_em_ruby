array_de_array = [[1,2], [3,4], [5]]
array_simples = array_de_array.flatten
arrey_dobrado = array_simples.map{ |numero| numero *2 }

puts "Array de Array: #{array_de_array}"
puts "Array simples: #{array_simples}"
puts "Array dobrado #{arrey_dobrado}"