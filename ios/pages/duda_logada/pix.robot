*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***

*** Keywords ***

Clicar na opcao de pix   
   [Arguments]     ${opcao}
   ${botao_opcao}    Set Variable     xpath=(//XCUIElementTypeButton[@value="${opcao}"][last()])
   Clicar no elemento                 ${botao_opcao}