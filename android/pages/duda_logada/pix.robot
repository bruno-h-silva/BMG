
*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
#DUDA PIX
${DUDA_PIX_HINT}                              id=${prefixo_qa}/imageButtonDudaWidgetMenuHintIcon
${DUDA_PIX_BTN_ENTENDI}                       id=${prefixo_qa}/entendi_button
${DUDA_PIX_BTN_FECHAR_MODAL}                  id=${prefixo_qa}/btn_fechar_modal
${DUDA_PIX_BTN_PAGAR_COM_QR_CODE}             id=${prefixo_qa}/primary_button
${DUDA_BTN_IR_PARA_PIX}                       ID=${prefixo_qa}/buttonBaseWalkthroughActionPrimary
${DUDA_PIX_BTN_IR_PARA_HOME}                  xpath=//android.widget.Button[@text="Ir para Pix"]
${DUDA_PIX_BTN_COMPARTILHAR_CHAVE_PIX}		  xpath=//android.widget.TextView[@text="Compartilhar chave Pix"]
${DUDA_PIX_BTN_CANCELAR_AGENDAMENTO}		  xpath=//android.widget.TextView[@text="Cancelar agendamento Pix"]
${DUDA_BTN_PRECISO_AJUDA}                     xpath=//android.widget.TextView[@text="Preciso de Ajuda"]
${DUDA_BTN_ACESSAR_SITE_BANCO}                xpath=//android.widget.TextView[@text="Acessar site do Banco Central"]
${DUDA_BTN_CADASTRAR_CHAVE_PIX}		          xpath=//android.widget.TextView[@text="Cadastrar chave"]
${DUDA_BTN_GERENCIAR_CHAVES_PIX}		      xpath=//android.widget.TextView[@text="Gerenciar chaves Pix"]
${DUDA_BTN_AJUSTAR_LIMITE_PIX}		          xpath=//android.widget.TextView[@text="Ajustar limite Pix"]
${DUDA_BTN_PIX_SAQUE_PIX_TROCO}               xpath=//android.widget.TextView[@text="Pix Saque e Pix Troco"]
${DUDA_TXT_DADOS_PESSOAIS}                    xpath=//android.widget.TextView[@text="Dados Pessoais"]

*** Keywords ***
Quando clico no hint do pix
    Abrir hint duda              ${DUDA_PIX_HINT} 

E clico no botão "Entendi"
    Swipe para baixo
    Clicar botão entendi duda    ${DUDA_PIX_BTN_ENTENDI} 

E clico em "${opcao}" da lista
    Swipe para baixo
    Quando clico na opção "${opcao}" da lista

E clico em "${opcao}" da lista com swipe
    Quando clico na opção "${opcao}" da lista com swipe

Quando fecho o modal do pix
    Clicar botao x na duda       ${DUDA_PIX_BTN_FECHAR_MODAL} 

Quando clico em "${opcao}"
    Swipe para baixo
    Quando clico na opção "${opcao}" da lista

Quando clico no botão "Cadastrar chave" 
    Clicar no botao    ${DUDA_BTN_CADASTRAR_CHAVE_PIX}

Quando clico no botão "Gerenciar chaves Pix" 
    Clicar no botao    ${DUDA_BTN_GERENCIAR_CHAVES_PIX}

Quando clico no botão "Ajustar limite Pix" 
    Clicar no botao    ${DUDA_BTN_AJUSTAR_LIMITE_PIX}

Quando clico no botao "Pagar Conta"
    Clicar no botao    ${DUDA_BTN_PAGAR_CONTA}

Quando clico no botao "Fazer um investimento"
    Swipe para encontrar elemento     90    90     10    40    500       ${DUDA_BTN_FAZER_INVESTIMENTO}

Quando clico no botao "Fatura do cartão"
    Swipe para encontrar elemento     90    90     10    40    500       ${DUDA_BTN_FATURA_CARTAO} 

Quando clico em Pagar com QR Code
    [Arguments]    ${opcao}
    Swipe para baixo
    Quando clico na opção "${opcao}" da lista
    Swipe para baixo
    Clicar no botao              ${DUDA_PIX_BTN_PAGAR_COM_QR_CODE} 
    Clicar no botao              ${DUDA_PIX_BTN_IR_PARA_HOME} 
 
Então sou redirecionado para a funcionalidade de Meus Contatos PIX
    Verificar se elemento está visível        ${BTN_CAD_NOVO_CONTATO_PIX}  
 
Então sou redirecionado para a Home de PIX no app
   Verificar se elemento está visível          ${PIX_BTN_ENVIAR_PIX} 
