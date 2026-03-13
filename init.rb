require_relative "display/servicos/cadastrar_produto"
require_relative "display/servicos/listar_produtos"
require_relative "display/servicos/retirar_produtos"
require_relative "dominio/entidades/produto"
require_relative "dominio/servicos/produto_servico"
require_relative "display/menu"

ProdutoServico.adicionar(Produto.new(id: Time.now.to_i, nome: "Produto 1", quantidade: 10, preco: 19.99))
ProdutoServico.adicionar(Produto.new(id: Time.now.to_i + 1, nome: "Produto 2", quantidade: 5, preco: 9.99))
ProdutoServico.adicionar(Produto.new(id: Time.now.to_i + 2, nome: "Produto 3", quantidade: 20, preco: 14.99))
iniciar_menu()