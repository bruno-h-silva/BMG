*** Settings ***
Resource    ../resources/base.robot

*** Keywords ***

#Quando
Quando clico na opção "2ª via da fatura"
    [Arguments]                             ${mensagem}
    Clicar no elemento                      ${DUDA_FATURA_TXT_VIEW_SEGUNDA_VIA_DA_FATURA}
    Verificar se o texto está visível       ${mensagem}
    Verificar se elemento está visível      ${DUDA_CARTOES_CARTAO_CREDITO}

#Então
Então sou direcionado para a funcionalidade de Fatura
    Verificar se elemento está visível    ${TELA_APP_FATURAS}

#E
E clico em um dos meus cartões no menu 2ª via da fatura
    [Arguments]                               ${mensagem}
    Clicar no elemento                        ${DUDA_CARTOES_CARTAO_CREDITO}
    Verificar se o texto está visível         ${mensagem}
    Validar lista de opções                   @{MENU_PERIODO_SEGUNDA_VIA}

E clico em "Última fatura fechada"
    Clicar no elemento    ${DUDA_FATURA_TXT_VIEW_ULTIMA_FATURA_FECHADA}

E visualizo o botão "Ver fatura"
    Verificar se elemento está visível    ${DUDA_FATURA_BTN_VER_FATURA}

E clico em "Ver meses anteriores"
    [Arguments]                            ${mensagem}    
    Clicar no elemento                     ${DUDA_FATURA_TXT_VIEW_VER_MESES_ANTERIORES}
    Verificar se o texto está visível      ${mensagem}
    Validar lista de opções                @{MENU_VER_MESES_ANTERIORES}

E clico em "Ver faturas"
    Clicar no elemento    ${DUDA_FATURA_TXT_VIEW_VER_FATURAS}
