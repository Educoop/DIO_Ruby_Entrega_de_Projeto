
class CadastrarProduto
  def cadastrar_produto()
    mensagem("Iniciando o cadastro de produtos!", "blue",false, false, 0.5)
    mensagem("Digite o nome do produto: ", "branco", false, false, 0)
    nome = gets.chomp

    mensagem("Digite a quantidade do produto: ", "branco", false, false, 0)
    quantidade = gets.to_i

    mensagem("Digite o preço do produto: ", "branco", false, false, 0)
    preco = gets.to_f

    p = Produto.new(id: Time.now.to_i, nome: nome, quantidade: quantidade, preco: preco)
    ProdutoServico.adicionar(p)
    mensagem("Produto cadastrado com sucesso!", "green")
  end
end