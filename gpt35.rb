pessoas = []

def adicionar_pessoa(lista, nome, idade)
    nova = {nome: nome , idade: idade }
    lista << nova
end

def listar_pessoas(lista)
    lista.each do |p|
        puts "#{p[:nome]} (#{p[:idade]} anos)"
    end
end

def buscar_pessoa(lista, nome)
    lista.find { |p| p[:nome].downcase == nome.downcase}
end

def remover_pessoa(lista, nome)
    pessoa = buscar_pessoa(lista, nome)

    if pessoa 
        lista.delete(pessoa)
        puts "#{nome} Removido."
    else
        puts "Pessoa não encontrada"
    end
end

adicionar_pessoa(pessoas, "Ana", 20)
adicionar_pessoa(pessoas, "Rafael", 21)
adicionar_pessoa(pessoas, "Ademar", 22)

puts "\nLista inicial:"
listar_pessoas(pessoas)

puts "\nBuscando 'Carlos':"
achado = buscar_pessoa(pessoas, "Carlos")
p achado

puts "\nRemovendo Ana:"
remover_pessoa(pessoas, "Ana")

puts "\nLista final:"
listar_pessoas(pessoas)