class RetirarProdutos
  def retirar(produtos = ProdutoServico.todos)
    Listar.new.lista_render()
    mensagem("Digite o nome do produto que deseja retirar: ", "yellow", false, false)
    nome = gets.chomp
    produto = produtos.find { |item| item.nome.downcase == nome.downcase }
    
    unless produto
      mensagem("Produto #{nome} nao encontrado.", "red")
      mensagem("Gostaria de tentar retirar um outro pedido?", "yellow", false, false)
      resp = gets.chomp.downcase
      if resp == "sim" || resp == "s"
        retirar(produtos)
        return
      else
        mensagem("Retirada cancelada.", "green")
        limpar_tela
        return
      end

      return
    end

    mensagem("Digite a quantidade que deseja retirar: ", "yellow", false, false)
    quantidade = gets.chomp.to_i

    if quantidade <= produto.quantidade
      produto.quantidade -= quantidade
      mensagem("Retirada realizada com sucesso!", "green")
      if produto.quantidade == 0
        produtos.delete(produto)
      end
    else
      mensagem("Quantidade insuficiente em estoque.", "red") 
    end
    mensagem("Gostaria de retirar outro produto?", "yellow", false, false)
    resp = gets.chomp.downcase 
    if resp == "sim" || resp == "s"
      retirar(produtos)
    end
  end
end
