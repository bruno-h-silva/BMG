*** Settings ***
Resource    ../resources/base.robot

*** Variables ***
${TRANSFERIR_BTN_OUTRA_CONTA}                        id=Outra conta
${TRANSFERIR_INPUT_AGENCIA}                          id=tf_agência_(sem_dígito)
${TRANSFERIR_INPUT_CONTA}                            id=tf_conta
${TRANSFERIR_INPUT_DIGITO}                           id=tf_dígito
${TRANSFERIR_TOGGLE_ON_SALVAR_CONTA}                 xpath=//XCUIElementTypeSwitch[@value="1"]
${TRANSFERIR_TITULO_TELA_DATA}                       xpath=//XCUIElementTypeStaticText[@name="Quando deseja transferir?"]
${TRANSFERIR_BTN_AGENDAR}                            id=Agendar
${TRANSFERIR_INPUT_VALOR}                            xpath=//XCUIElementTypeTextField[contains(@value,"R$")] 
${TRANSFERIR_TITULO_CONFIRME_DADOS}                  xpath=//XCUIElementTypeStaticText[@name="Confirme os dados:"]
${TRANSFERIR_BTN_CONFIRMAR_TRANSFERENCIA}            id=btn_confirmar_transferência
${TRANSFERIR_TITULO_AGENDAMENTO_SUCESSO}             xpath=//XCUIElementTypeStaticText[@name="Agendamento realizado com sucesso"]
${TRANSFERIR_DIA_1_CALENDARIO}                       xpath=(//XCUIElementTypeStaticText[@name="1"])[1]
${TRANSFERIR_TXT_SUCESSO}                            id=Transferência realizada com sucesso
${TRANSFERIR_BTN_FAVORECIDO}                         xpath=//XCUIElementTypeButton[contains(@name,"btn_")][1]
${TRANSFERIR_BTN_FAVORECIDO_CONTA}                   xpath=//XCUIElementTypeStaticText[@name="BANCO BMG S/A"][1]

*** Keywords ***
Acessar Transferências da tela Home
    Clicar no botao    ${HOME_TEXTVIEW_TRANSFERIR_DINHEIRO}

Agendar valor transferencia
    [Arguments]    ${valor}
    Clicar no botao    ${TRANSFERIR_BTN_FAVORECIDO}
    Clicar no botao    ${TRANSFERIR_BTN_FAVORECIDO_CONTA}
    Realizar agendamento de transferencia    ${valor}

Realizar agendamento de transferencia
    [Arguments]    ${valor}
    ${dia}=    Get Next Business Day    %e
    ${proximo_dia_util}=    ELEMENT_BY_TEXT    ${dia}
    Verificar se elemento está visível    ${TRANSFERIR_TITULO_TELA_DATA}
    Clicar até encontrar o elemento    ${TRANSFERIR_BTN_AGENDAR}    ${proximo_dia_util}
    Swipe para validar elemento    50    80    50    20    500    ${BTN_CONTINUAR}
    Clicar no botao    ${BTN_CONTINUAR}
    Limpar texto do campo    ${TRANSFERIR_INPUT_VALOR}
    Inserir texto    ${TRANSFERIR_INPUT_VALOR}    ${valor}
    Clicar no botao    ${BTN_CONTINUAR}
    Verificar se elemento está visível    ${TRANSFERIR_TITULO_CONFIRME_DADOS}
    Swipe para validar elemento    50    80    50    20    500    ${TRANSFERIR_BTN_CONFIRMAR_TRANSFERENCIA}
    Clicar no botao     ${TRANSFERIR_BTN_CONFIRMAR_TRANSFERENCIA}

Realizar transferencia
    [Arguments]    ${valor}
    Clicar no botao    ${TRANSFERIR_BTN_FAVORECIDO}
    Clicar no botao    ${TRANSFERIR_BTN_FAVORECIDO_CONTA}
    Verificar se elemento está visível    ${TRANSFERIR_TITULO_TELA_DATA}
    Swipe para validar elemento    50    80    50    20    500    ${BTN_CONTINUAR}
    Clicar no botão até ele não estar mais visível    ${BTN_CONTINUAR}
    Inserir texto    ${TRANSFERIR_INPUT_VALOR}    ${valor}
    Clicar no botao    ${BTN_CONTINUAR}
    Verificar se elemento está visível    ${TRANSFERIR_TITULO_CONFIRME_DADOS}
    Swipe para validar elemento    50    80    50    20    500    ${TRANSFERIR_BTN_CONFIRMAR_TRANSFERENCIA}
    Clicar no botão até ele não estar mais visível    ${TRANSFERIR_BTN_CONFIRMAR_TRANSFERENCIA}