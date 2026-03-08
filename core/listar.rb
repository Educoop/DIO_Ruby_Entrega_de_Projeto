require 'terminal-table'

def listar(produtos)
  if produtos.empty?
    mensagem("Nenhum produto cadastrado!", "red")
  else
    mensagem("Lista de Produtos:", "green", false, false)

    linhas = produtos.map do |produto|
      [
        produto[:id],
        produto[:nome],
        produto[:quantidade],
        format('%.2f', produto[:preco]).tr('.', ',')
      ]
    end

    tabela = Terminal::Table.new(
      headings: ['ID', 'Nome', 'Quantidade', 'Preco (R$)'],
      rows: linhas
    )

    puts tabela
  end
end