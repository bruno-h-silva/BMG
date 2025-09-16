*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${contra_cheque}            ${duda.contra_cheque}
${mensagem}                 ${duda.contra_cheque.mensagem}

*** Test Cases ***

CT01 - Validar FAQ Contra-cheque
    [Tags]     CT-001    SZERO-1222    bruno.hsilva
    Dado que realizei uma pesquisa na duda                ${contra_cheque.cpf}           ${contra_cheque.senha}    ${contra_cheque.pesquisa}
    Então visualizo a mensagem                            ${mensagem.faq}

CT02 - Validar Ver extrato
    [Tags]     CT-002    SZERO-1223    vinicius.franca
    Dado que realizei uma pesquisa na duda                ${contra_cheque.cpf}           ${contra_cheque.senha}    ${contra_cheque.pesquisa}
    E clico na opção "Ver extrato" da lista
    Então visualizo a mensagem			                  ${mensagem.faq_ajuda}
    E visualizo os botões com a lista                     ${MENU_EXTRATO_CONTRA_CHEQUE}
