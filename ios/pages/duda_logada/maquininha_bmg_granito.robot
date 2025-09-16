*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
${DUDA_MAQUININHA_BMG_GRANITO_BTN_SABER_MAIS}			    xpath=(//XCUIElementTypeStaticText[@name="Saber mais"][@visible="true"])
${DUDA_MAQUININHA_BMG_GRANITO_BTN_ATENDIMENTO_WHATSAPP}		xpath=(//XCUIElementTypeStaticText[@name="Atendimento via Whatsapp"][@visible="true"])

*** Keywords ***