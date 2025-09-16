*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
${DUDA_TEXTVIEW_DESCONTO_PRESENCIAL}            xpath=(//XCUIElementTypeStaticText[contains(@name,"Aqui no Bmg você tem desconto em compras presenciais nas redes Drogaria São Paulo e Drogarias Pacheco!")][@visible="true"])
${DUDA_BTN_HINT}                                xpath=(//XCUIElementTypeStaticText[@name="Informação"][@visible="true"])
${DUDA_TEXTVIEW_VALE_LEMBRAR}                   xpath=(//XCUIElementTypeStaticText[@name="Vale lembrar:"][@visible="true"])
${DUDA_BTN_VEJA_O_REGULAMENTO}                  xpath=(//XCUIElementTypeStaticText[@name="Veja o Regulamento "][@visible="true"])
${DUDA_BTN_CONHECER_CARTOES_FARMACIA}           xpath=(//XCUIElementTypeStaticText[@name="Conhecer cartões Bmg"][@visible="true"])
