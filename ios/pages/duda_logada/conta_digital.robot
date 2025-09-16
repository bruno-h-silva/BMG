*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***

${DUDA_CONTA_DIGITAL_BTN_VER_MINHA_CONTA} 		    xpath=(//XCUIElementTypeStaticText[@name="Ver minha conta"][@visible="true"])
${DUDA_CONTA_DIGITAL_TEXT_INFORMACOES_CONTA}		xpath=(//XCUIElementTypeStaticText[@name="Saldo disponível"][@visible="true"])

*** Keywords ***