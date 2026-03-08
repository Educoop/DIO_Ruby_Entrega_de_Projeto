def retirar(produtos)
  listar(produtos)
  mensagem("Digite o nome do produto que deseja retirar: ", "yellow", false, false)
  nome = gets.chomp
  produto = produtos.find { |p| p[:nome].downcase == nome.downcase }
  
  if produto
    mensagem("Digite a quantidade que deseja retirar: ", "yellow", false, false)
    quantidade = gets.chomp.to_i
    
    if quantidade <= produto[:quantidade]
      produto[:quantidade] -= quantidade
      mensagem("Retirada realizada com sucesso!", "green")
      if produto[:quantidade] == 0
        produtos.delete(produto)
      end
    else
      mensagem("Quantidade insuficiente em estoque.", "red")
    end
  else
    mensagem("Produto não encontrado.", "red")
  end
  mensagem("Gostaria de retirar um outro pedido?", "yellow", false, false)
  resp = gets.chomp.downcase
  if resp == "sim" || resp == "s"
    retirar(produtos)
  end
end