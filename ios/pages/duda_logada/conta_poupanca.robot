*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
${DUDA_CONTA_POUPANCA_CONTADIGITAL}                xpath=(//XCUIElementTypeStaticText[@name='Conta Digital'][@visible="true"])
${DUDA_CONTA_POUPANCA_BMGYOUTUBE}                  xpath=//XCUIElementTypeStaticText[@name="Conta Positiva Bmg"]

*** Keywords ***
Quando clico no hint da Duda
    Abrir hint duda    ${DUDA_EMPRESTIMOS_HINT}