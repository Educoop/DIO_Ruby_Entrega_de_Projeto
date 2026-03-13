class Produto #Classe anemica
  attr_accessor :id, :nome, :preco, :quantidade

  def initialize(id:, nome:, preco:, quantidade:)
    self.id = id
    self.nome = nome
    self.preco = preco
    self.quantidade = quantidade
  end
end