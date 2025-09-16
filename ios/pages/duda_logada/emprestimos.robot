*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
#DUDA PIX
${DUDA_EMPRESTIMOS_HINT}                        id=${prefixo_${ENV}}/informacao_image_button
${DUDA_EMPRESTIMOS_FECHAR_HINT}                 id=btn_fechar
${DUDA_EMPRESTIMOS_ENTENDI_HINT}                xpath=(//XCUIElementTypeStaticText[@name="Entendi"][@visible="true"])
${DUDA_BTN_PERGUNTAS_FREQUENTES}                xpath=//android.widget.Button[@text='Perguntas frequentes']
${DUDA_BTN_MAIS_SOBRE_BMG_CARD}                 xpath=//android.widget.Button[@text='Mais sobre o Bmg Card']
${DUDA_BTN_EMPRESTIMO_CONSIGNADO}               xpath=(//XCUIElementTypeStaticText[@name="Empréstimo consignado"][@visible="true"])
${DUDA_BTN_PORTABILIDADE}                       xpath=//android.widget.Button[@text="Portabilidade"]
${DUDA_BTN_PORTABILIDADE_DE_CREDITO}            xpath=//android.widget.Button[@text="Portabilidade de Crédito"]
${DUDA_BTN_BAIXAR_APP_INSS}                     xpath=//android.widget.Button[@text="Baixar app Meu INSS"]
${DUDA_BTN_GOOGLE_PLAY}                         xpath=//android.widget.Button[contains(@text, "Baixar Meu INSS no Google Play")]
${DUDA_BTN_APPLE_STORE}                         xpath=//android.widget.Button[contains(@text, "Baixar Meu INSS na Apple Store")]
${DUDA_BTN_PORTABILIDADE_DE_SALARIO}            xpath=(//XCUIElementTypeStaticText[@name="Portabilidade do Salário"][@visible="true"])
${DUDA_FAQ_SISTEMA_OPERACIONAL}                 xpath=//android.widget.TextView[contains(@text, "Certo, selecione o sistema operacional do seu celular (a loja de apps do seu aparelho) e eu te encaminho pra baixar o aplicativo Meu INSS agora mesmo")]
${DUDA_FAQ_PORTABILIDADE_DE_CREDITO}            xpath=//android.widget.TextView[contains(@text, "a Portabilidade de Crédito é a possibilidade que você tem de transferir seu consignado de uma instituição financeira para outra instituição, desde que o valor e o prazo da operação nessa nova instituição não sejam superiores ao saldo devedor e ao prazo restante da operação de crédito portada.")]
${DUDA_BTN_CONHECER_CARTAO_CONSIG}              xpath=//android.widget.Button[@text='Conhecer cartão consignado']
${DUDA_BTN_CONTRATAR_EMPRESTIMO_CONSIGNADO}     xpath=//android.widget.Button[@text="Contratar empréstimo consignado"]
${DUDA_TXT_EMPRESTIMO_CONSIGNADO}               xpath=//android.widget.Button[@content-desc="Empréstimo consignado"]
${DUDA_BTN_SAIBA_MAIS}                          xpath=//android.widget.Button[@text='Saiba mais']
${DUDA_BTN_EMPRESTIMO_GARANTIA}                 xpath=//android.widget.Button[@content-desc="Empréstimo com garantia"]
${DUDA_BTN_FAZER_SIMULACAO}                     xpath=(//XCUIElementTypeStaticText[@name="Fazer simulação"][@visible="true"])
${DUDA_BTN_VEICULO_GARANTIA}                    xpath=//android.widget.Button[@content-desc="Simular com veículo como garantia"]
${DUDA_BTN_IMOVEL_GARANTIA}                     xpath=//android.widget.Button[@content-desc="Simular com imóvel como garantia"]
${DUDA_BTN_EMPRESTIMO_SAIBA_MAIS}               xpath=//android.widget.Button[@content-desc="Saiba mais"]
${DUDA_BTN_EMPRESTIMO_PESSOAL}                  xpath=//android.widget.Button[@content-desc="Empréstimo pessoal"]
${DUDA_BTN_DUVIDAS_FREQUENTES}                  xpath=//android.widget.TextView[@text='Dúvidas frequentes']
${DUDA_BTN_CONSULTAR_CONTRATOS}                 xpath=//android.widget.Button[@content-desc="Consultar contratos"]
${DUDA_BTN_ANTECIPACAO_ANIVERSARIO}             xpath=//android.widget.Button[@content-desc="Antecipação de Saque Aniversário"]
${DUDA_BTN_BUSCAR_CONTRATOS}                    xpath=//android.widget.Button[@content-desc="Buscar contratos"]
${DUDA_BTN_QUERO_SABER_MAIS}                    xpath=//android.widget.Button[@content-desc="Quero saber mais"]
${DUDA_BTN_REFINANCIAMENTO}                     xpath=//android.widget.Button[@content-desc="Refinanciamento"]
${DUDA_BTN_BUSCAR_LOJA_HELP}                    xpath=//android.widget.Button[@content-desc="Buscar uma loja help!"]
${DUDA_BTN_CARTAO_CONSIGNADO}                   xpath=(//XCUIElementTypeStaticText[@name="Cartão consignado"][@visible="true"])
${DUDA_BTN_SOLICITAR_PORTABILIDADE}             xpath=//XCUIElementTypeButton[@name="btn_solicitar_portabilidade"]
@{FINANCIAMENTO_LISTA_1}	                     Cartão Consignado 	    Cartão Consignado Benefício		Empréstimo com garantia		Empréstimo Consignado		Empréstimo Dinheiro Extra		Empréstimo Pessoal no Cartão		Saque Aniversário FGTS		Mais sobre empréstimos		Menu Inicial 	Finalizar 	

*** Keywords ***

E clico no botão 'Entendi' da hint
    Clicar botão entendi duda               ${DUDA_EMPRESTIMOS_ENTENDI_HINT} 

E clico no 'X' no canto superior direito
    Clicar botao x na duda                  ${DUDA_EMPRESTIMOS_FECHAR_HINT}  
       
Clicar na opcao de cartao consignado
   [Arguments]     ${opcao}
   Swipe para baixo
   Clicar no elemento          xpath=//android.widget.TextView[contains(@text,'${opcao}')] 
       
Clicar no botão de cartao consignado
   [Arguments]     ${opcao}
   Clicar no elemento          xpath=//android.widget.Button[@text="${opcao}"] 

Clicar na opcao de emprestimo
   [Arguments]     ${opcao}
   Sleep  5
   Swipe para encontrar elemento    90    94    10    94     3000        xpath= xpath=//XCUIElementTypeStaticText[@name="${opcao}"][@visible="true"]