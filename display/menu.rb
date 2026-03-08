require_relative "operacoes_de_tela"
require_relative "../core/cadastro"

def iniciar_menu(produtos)
  loop do
    mensagem("Bem-vindo ao sistema de estoque", "green", false, false)
    mensagem("===== Escolha uma das opções abaixo: =====","yellow", false, false)
    mensagem("
      #{azul("1")} - Cadastro de Produtos
      #{azul("2")} - Lista de produtos
      #{azul("3")} - Retirada de produto
      #{azul("4")} - Sair
    ","branco", false, false)
    
    opcoes = gets.to_i

    case opcoes
    when 1
      mensagem("Cadastro", "blue",true, true, 0.5)
      cadastrar(produtos)
    when 2
      mensagem("Lista", "blue",true, true, 0.5)
      listar(produtos)
      puts "\n Pressione Enter para continuar..."
      gets
      limpar_tela
    when 3
      mensagem("Retirada", "blue",true, true, 0.5)
      retirar(produtos)
    when 4
      limpar_tela
      mensagem("Volte sempre", "green")
      exit()
    else
      mensagem("Número inválido, por favor insira outro número!", "red")
    end
  end
end