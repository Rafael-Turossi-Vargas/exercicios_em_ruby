puts "Digite 5 números"
numeros = []
5.times do 
    n = gets.chomp.to_i
    numeros << n
end
numeros.each do |n|
    if n % 2 == 0
        puts "numeros pares #{n}" 
    end
end

