def listar_alunos(alunos)
  puts "Lista de alunos:"
  alunos.each do |aluno|
    puts "- #{aluno[:nome]} (nota: #{aluno[:nota]})"
  end
end

def filtrar_aprovados(alunos)
  alunos.select { |aluno| aluno[:nota] >= 6 }
end

def media_geral(alunos)
  notas = alunos.map { |a| a[:nota] }
  notas.sum / notas.length
end

alunos = [
  { nome: "Ana", nota: 8.5 },
  { nome: "João", nota: 5.2 },
  { nome: "Maria", nota: 9.1 },
  { nome: "Paulo", nota: 4.0 }
]

listar_alunos(alunos)

puts "\nAprovados:"
filtrar_aprovados(alunos).each do |aluno|
  puts "- #{aluno[:nome]} (nota: #{aluno[:nota]})"
end

puts "\nMédia geral da turma: #{media_geral(alunos).round(2)}"
