*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
${DUDA_INVESTIR_TXT_VIEW_VOLTAR_AO_MENU_PRINCIPAL}             xpath=(//XCUIElementTypeStaticText[@name='Voltar ao menu principal'][@visible="true"])
${DUDA_INVESTIR_TXT_VIEW_FINALIZAR}                            xpath=(//XCUIElementTypeStaticText[@name='Finalizar'][@visible="true"])

*** Keywords ***

