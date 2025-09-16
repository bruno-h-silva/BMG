*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
${DUDA_BTN_TODOS_LANCAMENTOS}             xpath=(//XCUIElementTypeStaticText[@name="Todos Lançamentos"][@visible="true"])
${DUDA_BTN_ULTIMOS_7_DIAS}                xpath=(//XCUIElementTypeStaticText[@name="Últimos 7 dias"][@visible="true"])
${DUDA_BTN_VER_EXTRATO}                   xpath=(//XCUIElementTypeStaticText[@name="Ver Extrato"][@visible="true"])
${DUDA_TXT_EXTRATO_POUPA}                 xpath=(//XCUIElementTypeStaticText[@name="Extrato Poupa pra Mim"][@visible="true"])
${DUDA_TXT_ALTERACAO_CADASTRAL}           xpath=(//XCUIElementTypeStaticText[@name="Atualização cadastral"][@visible="true"])
${DUDA_BTN_ALTERAR_DADOS_CADASTRAIS}      xpath=(//XCUIElementTypeStaticText[@name="Alterar dados cadastrais"][@visible="true"])
${DUDA_BTN_ATIVAR_POUPA_PEDAGIO}          xpath=(//XCUIElementTypeStaticText[@name="Ativar Poupa pra Mim"][@visible="true"])
${DUDA_BTN_VER_MEU_EXTRATO}               xpath=(//XCUIElementTypeStaticText[@name="Ver meu extrato PPM"][@visible="true"])
${DUDA_BTN_ATIVAR_POUPA_PEDAGIO}          xpath=(//XCUIElementTypeStaticText[@name="Ativar Poupa pra Mim"][@visible="true"])
${DUDA_BTN_BAIXAR_SALDO_ANUAL}            xpath=(//XCUIElementTypeStaticText[@name="Baixar"][@visible="true"])
${DUDA_DOC_SALDO_ANUAL}                   xpath=(//*[contains(@name, 'CNPJ: 61.186.680/0050-52')][@visible="true"])

*** Keywords ***
 Token SMS Duda
    Adicionar senha Token
    Clicar no botao                            ${LOGIN_BTN_VAMOS_COMECAR}   
    Clicar no botao                            ${LOGIN_BTN_ENVIAR_CODIGO}
    Wait Until Element Is Visible              ${TOKEN_BTN_TECLA_4}             ${TIMEOUT}   
    Repeat Keyword    6   Click Element        ${TOKEN_BTN_TECLA_4}  
    Click Text 		        	                 Continuar
    Clicar no elemento                         ${PIX_BTN_CONTINUAR_VALIDACAO_CVV}
    Clicar no elemento                         ${PIX_BTN_CONTINUAR_VALIDACAO_CVV}
