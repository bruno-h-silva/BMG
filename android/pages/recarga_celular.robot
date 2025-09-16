*** Settings ***
Resource    ../resources/base.robot

*** Variables ***

${SALDO_CONTA_HOME_TEXT_VIEW_TOQUE_PARA_MOSTRAR} 	 xpath=//android.view.View[@content-desc="Toque para mostrar"]
${RECARGA_CELULAR_BTN_HOME}					          xpath=//android.widget.Button[@content-desc="Recarga de Celular"]
${RECARGA_CELULAR_BTN_PROXIMO_BANNER}			       id=${prefixo_qa}/nextImageView	
${RECARGA_CELULAR_TEXT_VIEW_PULAR}				       id=${prefixo_qa}/jumpTextView
${RECARGA_CELULAR_BTN_QUERO_RECARREGAR}				 id=${prefixo_qa}/buttonRecargaIntroducao
${RECARGA_CELULAR_BTN_AGENDA_CONTATOS}              id=${prefixo_qa}/image_button_recarga_celular_inserir_numero        
${RECARGA_CELULAR_NUMERO_CONTATO}                   xpath=//android.widget.TextView[@text="Firstname1 Lastname1"]
${RECARGA_CELULAR_BTN_MENU_LATERAL_RECARGA}         xpath=//android.view.View[@content-desc="Recarregar celular"]
${RECARGA_CELULAR_BTN_TOQUE_PARA_MOSTRAR}           id=${prefixo_qa}/buttonToqueParaMostrar
${RECARGA_CELULAR_CAMPO_TELEFONE}                   id=${prefixo_qa}/edit_text_recarga_celular_inserir_numero
${RECARGA_CELULAR_BTN_CONTINUAR_VALOR}              id=${prefixo_qa}/button_recarga_celular_inserir_numero
${RECARGA_CELULAR_BTN_VALOR_RECARGA}                id=${prefixo_qa}/item_button
${RECARGA_CELULAR_BTN_CONTINUAR_REVISAO}            id=${prefixo_qa}/buttonContinuarParaRevisao
${RECARGA_CELULAR_BTN_CONFIRMAR_RECARGA}            id=${prefixo_qa}/buttonContinuarParaSenha
${RECARGA_CELULAR_TXT_CONCLUSAO_RECARGA}            xpath=//android.widget.TextView[contains(@text, 'foi concluída')]
${RECARGA_CELULAR_BTN_CONSULTAR_EXTRATO}            xpath=//android.widget.TextView[@text="Consultar extrato"]
${RECARGA_CELULAR_BTN_NOVA_RECARGA}                 xpath=//android.widget.TextView[contains(@text, 'Nova recarga')]
${RECARGA_CELULAR_MODAL_RECARGA}                    xpath=//android.widget.TextView[contains(@text, 'Recarga de Celular')]
${RECARGA_CELULAR_BTN_EDITAR_OPERADORA}			    id=${prefixo_qa}/buttonEditarOperadoraRevisarDados
${RECARGA_CELULAR_BTN_EDITAR_CELULAR}               id=${prefixo_qa}/buttonEditarCelularRevisarDados
${RECARGA_CELULAR_BTN_EDITAR_VALOR}                 id=${prefixo_qa}/buttonEditarValorRecargaRevisarDados
${RECARGA_CELULAR_BTN_EDITAR_CAMPO_VALOR}           id=${prefixo_qa}/editTextEscolhaValor
${RECARGA_CELULAR_BTN_VALOR_7}                      xpath=//android.widget.Button[contains(@text,'7,00')]
${RECARGA_CELULAR_BTN_VALOR_300}                    xpath=//android.widget.Button[contains(@text,'300,00')]

*** Keywords ***

 Token SMS Recarga
    Adicionar senha Token
    Clicar no botao                            ${LOGIN_BTN_VAMOS_COMECAR}   
    Clicar no botao                            ${LOGIN_BTN_ENVIAR_CODIGO}
    Wait Until Element Is Visible              ${TOKEN_LABEL_SENHA}
    Repeat Keyword    6    Input Text Into Current Element            4
    Sleep                                       6s
    Wait Until Page Does Not Contain Element   ${PIX_BTN_TOKEN_LOADING} 
    Clicar no botao                            ${PIX_BTN_TOKEN_CONTINUAR}
    Wait Until Page Does Not Contain Element   ${PIX_BTN_TOKEN_LOADING}
    Sleep                                       6s
    Clicar no elemento                         ${PIX_BTN_CONTINUAR_VALIDACAO_CVV}
    Wait Until Page Does Not Contain Element   ${PIX_BTN_TOKEN_LOADING}
    #Clicar no elemento                         ${PIX_BTN_CONTINUAR_VALIDACAO_CVV}
    Click Element                              ${PIX_LBL_SENHA}
    Wait Until Page Does Not Contain Element   ${PIX_BTN_TOKEN_LOADING}
    Adicionar senha Token

Alterar campo operadora na tela de revisão
   [Arguments]                              ${operadora_alterada}
   Wait Until Element Is Visible	           ${RECARGA_CELULAR_BTN_EDITAR_OPERADORA}
   Clicar no botao			                 ${RECARGA_CELULAR_BTN_EDITAR_OPERADORA}
   E seleciono uma operadora		           ${operadora_alterada}
   Clicar no botao                          ${RECARGA_CELULAR_BTN_CONTINUAR_VALOR} 
   Clicar no botao                          ${RECARGA_CELULAR_BTN_VALOR_RECARGA}
