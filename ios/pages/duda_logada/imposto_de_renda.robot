*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
${DUDA_IMPOSTODERENDA_BTN_TABELA}                       xpath=(//XCUIElementTypeStaticText[@name="Tabelas do imposto de renda"][@visible="true"])
${DUDA_IMPOSTODERENDA_BTN_MINHA_CONTA}                  xpath=(//XCUIElementTypeStaticText[@name="Minha conta corrente"][@visible="true"])
${DUDA_BTN_RESGATAR_BENEFICIO}                          xpath=//XCUIElementTypeStaticText[@name="Resgatar benefício"]