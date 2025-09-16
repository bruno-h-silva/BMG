*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***

${DUDA_BTN_TARIFA_TRANSACOES_BANCARIAS}                xpath=(//XCUIElementTypeStaticText[@name="Tarifa para transações bancárias"][@visible="true"])     
${DUDA_BTN_CESTA_DE_SERVIÇO}                           xpath=(//XCUIElementTypeStaticText[@name="Ver minha cesta de serviços"][@visible="true"])  
${DUDA_TXT_VIEW_CESTA_SERVICOS}                        xpath=(//XCUIElementTypeStaticText[@name="Cesta de Serviços"][@visible="true"])    
${DUDA_TXT_VIEW_CESTA_DIGITAL}                         xpath=(//XCUIElementTypeStaticText[@name="Conta digital"][@visible="true"])  
${DUDA_TXT_VIEW_AJUDA_APP}                             xpath=(//XCUIElementTypeStaticText[@name="Ajuda"][@visible="true"])  

*** Keywords ***
 Clicar na opcao de tarifa   
   [Arguments]     ${opcao}
   ${botao_opcao}    Set Variable     xpath=(//XCUIElementTypeStaticText[@name="${opcao}"][@visible="true"])
   Clicar no elemento                 ${botao_opcao}