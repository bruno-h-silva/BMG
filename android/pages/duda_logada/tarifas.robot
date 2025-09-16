*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***

${DUDA_BTN_TARIFA_TRANSACOES_BANCARIAS}                xpath=//android.widget.Button[@text="Tarifa para transações bancárias"]     
${DUDA_BTN_CESTA_DE_SERVIÇO}                xpath=//android.widget.Button[@text="Ver minha cesta de serviços"]  

*** Keywords ***
 Clicar na opcao de tarifa   
   [Arguments]     ${opcao}
   ${botao_opcao}    Set Variable     xpath=//android.widget.Button[@text="${opcao}"]
   Clicar no elemento                 ${botao_opcao}