*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
${DUDA_TEXTVIEW_SEGURANCA}                    xpath=(//XCUIElementTypeStaticText[contains(@name,"Sobre qual seguro você gostaria de saber mais?")][@visible="true"])
${DUDA_BTN_SEGURO_PRESTAMISTA}                xpath=(//XCUIElementTypeStaticText[@name="Seguro Prestamista"][@visible="true"])
${DUDA_BTN_SEGURO_DE_VIDA}                    xpath=(//XCUIElementTypeStaticText[@name="Seguro de Vida"][@visible="true"])
${DUDA_BTN_PERGUNTAS_FREQUENTES}              xpath=(//XCUIElementTypeStaticText[@name="Perguntas frequentes"][@visible="true"])
${DUDA_BTN_MENU_INICIAL_SEGURO_PRESTAMISTA}    xpath=(//XCUIElementTypeStaticText[@name="Menu inicial"][@visible="true"])
${DUDA_BTN_FINALIZAR_SEGURO_PRESTAMISTA}      xpath=(//XCUIElementTypeStaticText[@name="Finalizar"][@visible="true"])
${DUDA_TEXTVIEW_MAIS_SEGURANCA_PARA_FAMILIA}    xpath=(//XCUIElementTypeStaticText[contains(@name,"Mais segurança e tranquilidade para você e sua família")][@visible="true"])
