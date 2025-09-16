*** Settings ***
Resource    ../../resources/base.robot

*** Keywords ***
Clicar na opcao da lista de cartão feminino 
   [Arguments]     ${opcao}
   ${botao_opcao}    Set Variable     xpath=//android.widget.TextView[@text="${opcao}"]
   Sleep   2
   Swipe para baixo
   Clicar no elemento                 ${botao_opcao}
