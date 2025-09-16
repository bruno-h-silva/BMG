*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***

${DUDA_BTN_ALTERAR_DADOS}              xpath=(//XCUIElementTypeStaticText[@name="Alterar dados cadastrais"][@visible="true"])
${DUDA_BTN_VOLTAR_MENU}                xpath=(//XCUIElementTypeStaticText[@name="Voltar ao menu principal"][@visible="true"])
${DUDA_BTN_FINALIZAR_ALTERAR_RENDA}    xpath=(//XCUIElementTypeStaticText[@name="Finalizar"][@visible="true"])

*** Keywords ***
