def media(lista)
    return lista.sum.to_f / lista.length
end
puts media([30,70,20]).round
puts media([27.8, 11.2, 4.87]).round(2)