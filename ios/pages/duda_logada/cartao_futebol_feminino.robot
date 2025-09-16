*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
@{VANTAGENS_lISTA_1}	                      Confira as vantagens do Cartão Futebol Feminino Bmg:      

@{VANTAGENS_lISTA_2}				         	 Não tem anuidade;	     Não tem taxas;	     Cashback em todas as compras no crédito e no débito;		   Bandeira Mastercard para compras nacionais e internacionais;		 Pontos no programa Mastercard Surpreenda e Samsung Rewards;		 Desconto em farmácias;		   Saques na rede Banco 24Horas;		  Pagamento por aproximação;		  Entrada gratuita em exposições no Museu do Futebol em São Paulo.
 
@{VANTAGENS_lISTA_3}				    	       Tem dúvidas sobre o Cartão Futebol Feminino? Toque abaixo e saiba mais sobre um cartão que representa muitas!
  
*** Keywords ***
Clicar na opcao da lista de cartão feminino 
   [Arguments]     ${opcao}
   ${botao_opcao}    Set Variable     xpath=(//XCUIElementTypeStaticText[@name="${opcao}"][@visible="true"])
   Sleep   2
   Swipe para baixo
   Clicar no elemento                 ${botao_opcao}

Validar listas de mensagens de faq
   FOR    ${texto}    IN    @{VANTAGENS_lISTA_1}
   Validar mensagem         ${texto}
   END

   FOR    ${texto}    IN    @{VANTAGENS_lISTA_2}
   Validar mensagem         ${texto}
   END

   FOR    ${texto}    IN    @{VANTAGENS_lISTA_3}
   Validar mensagem         ${texto}
   END