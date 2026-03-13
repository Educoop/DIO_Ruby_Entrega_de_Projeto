
class Listar
  require 'terminal-table'
  def listar()
    lista_render()
    mensagem("Pressione Enter para continuar...", "yellow", false, false)
    gets
    limpar_tela
  end

  def lista_render()
    if ProdutoServico.todos.empty?
      mensagem("Nenhum produto cadastrado!", "red")
    else
      mensagem("Lista de Produtos:", "green", false, false)

      table = Terminal::Table.new do |t|
        t.headings = ['ID', 'Nome', 'Quantidade', 'Preco (R$)']
        ProdutoServico.todos.each do |produto|
          t.add_row [produto.id, produto.nome, produto.quantidade, format('%.2f', produto.preco).tr('.', ',')]
        end
      end
      puts table
    end
  end
end