def formatar_pessoa(p)
   texto = "#{p[:nome]}\nTem #{p[:idade]} anos."
   texto.split("\n").join(" ")
end
pessoa = { nome: "Ana", idade: 20}
puts formatar_pessoa(pessoa)