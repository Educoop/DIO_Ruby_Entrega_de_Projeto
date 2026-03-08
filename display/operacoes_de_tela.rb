def mensagem(msg,cor = "branco", usar_timer = true, usar_limpar_tela = true, timer = 3)
  limpar_tela if usar_limpar_tela
  
  if cor == "green" 
    puts "\e[32m#{msg}\e[0m"
  elsif cor == "red"
    puts "\e[31m#{msg}\e[0m"
  elsif cor == "blue" 
    puts "\e[34m#{msg}\e[0m"
  elsif cor == "yellow"
    puts "\e[33m#{msg}\e[0m"
  else
    puts msg
  end

  sleep(timer) if usar_timer
  limpar_tela if usar_limpar_tela
end

def limpar_tela
  if Gem.win_platform?
    system("cls")
  else
    system("clear")
  end
end

def verde(msg)
  return "\e[32m#{msg}\e[0m"
end

def azul(msg)
  return "\e[34m#{msg}\e[0m"
end

def vermelho(msg)
  return "\e[31m#{msg}\e[0m"
end

def amarelo(msg)
  return "\e[33m#{msg}\e[0m"
end
