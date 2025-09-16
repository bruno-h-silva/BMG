*** Settings ***
Resource    ../resources/base.robot

*** Variables ***
${DUDA_BTN_FALE_COM_DUDA}                            id=btn_fale_com_a_duda
${DUDA_BTN_INICIAR_ATENDIMENTO}                      xpath=//XCUIElementTypeButton[@name="btn_iniciar_atendimento"][@visible="true"]
${DUDA_BTN_INICIAR_ATENDIMENTO_POSICAO_2}            xpath=(//XCUIElementTypeButton[@name="btn_iniciar_atendimento"][@visible="true"])[2] 
${DUDA_BTN_CARTOES}                                  xpath=//XCUIElementTypeStaticText[@name="Cartões Bmg"][@visible="true"]  
${DUDA_TITLE_IDENTIFICACAO}                          xpath=//XCUIElementTypeStaticText[@name="Identificação"]
${DUDA_BARRA_NAVEGACAO}                              id=TabBarItemTitle
${DUDA_BTN_ENTENDI}                                  xpath=//XCUIElementTypeStaticText[@name="Entendi"][@visible="true"]
${DUDA_BTN_ABRA_CONTA}                               xpath=//XCUIElementTypeStaticText[@name="Abra sua conta"][@visible="true"]
${DUDA_BTN_AVALIAR_INFORMACAO}                       xpath=//XCUIElementTypeStaticText[@name="Avaliar informação"][@visible="true"]
${DUDA_BTN_MENU_ANTERIOR}                            xpath=//XCUIElementTypeStaticText[@name="Menu anterior"][@visible="true"]
${DUDA_BARRA_NAVEGACAO_OPCOES}                       xpath=//XCUIElementTypeTextField[@name="URL"]
${DUDA_BTN_LOGO_GOOGLE_PLAY}                         id=Logotipo do Google Play
${DUDA_BTN_LOGO_APP_STORE}                           id=Uso de Dados Pessoais
${DUDA_BTN_FECHAR_HINT}                              id=btn_fechar

*** Keywords ***
E clico em "${opcao}" da duda deslogada
    ${opcao}              Set Variable        xpath=//XCUIElementTypeStaticText[@name="${opcao}"][@visible="true"]
    Swipe para encontrar elemento duda    50    80    50    1    500    ${opcao}

Swipe para baixo Duda deslogada
    Sleep    2
    Do Swipe By Percent         50     50     50    10  2000

Validar URL
    [Arguments]    ${site}
    Clicar no botao                  ${DUDA_BARRA_NAVEGACAO}
    Sleep    3s
    Element Should Contain Text      ${DUDA_BARRA_NAVEGACAO_OPCOES}    ${site}

E clico em "${opcao}" da duda deslogada com swipe
    ${opcao}              Set Variable        xpath=//XCUIElementTypeStaticText[contains(@name,'${opcao}')][@visible="true"]
    Swipe para validar elemento    50     70     50    10    500    ${opcao}
    Do Swipe By Percent         50     70     50    10    500
    Clicar no elemento    ${opcao}