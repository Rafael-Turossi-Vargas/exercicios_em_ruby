def ler_nota
    puts "digite a nota"
    gets.chomp.to_f
end

def calcular_media(notas)
    notas.sum / notas.length
end

def mostrar_resultado(media)
    if media >= 6
        puts "AProvado! Média #{media.round(2)}"
    else
        puts "Reprovado! Média #{media.round(2)}" 
    end
end

notas = []

3.times do 
    notas << ler_nota
end

media_final = calcular_media(notas)
mostrar_resultado(media_final)