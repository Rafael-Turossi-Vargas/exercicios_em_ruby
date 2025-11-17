def contar_ocorrencias(lista, nome)
    lista.count(nome)
end
puts contar_ocorrencias(["Ana", "João", "Ana", "Rafael", "Ana"], "Ana")
puts contar_ocorrencias(["Paulo", "Maria", "Maria"], "Maria")