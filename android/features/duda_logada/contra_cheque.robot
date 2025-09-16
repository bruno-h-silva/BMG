*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${contra_cheque}            ${duda.contra_cheque}
${mensagem}                 ${duda.contra_cheque.mensagem}

*** Test Cases ***
CT01 - Validar FAQ Contra-cheque
    [Tags]     CT-001    SZERO-1045    vinicius.franca
    Dado que realizei uma pesquisa na duda                ${contra_cheque.cpf_ct01}           ${contra_cheque.senha}    ${contra_cheque.pesquisa}
    Então visualizo a mensagem                            ${mensagem.faq}

CT02 - Validar Ver extrato
    [Tags]     CT-002    SZERO-1047    bruna.aribeiro
    Dado que realizei uma pesquisa na duda                ${contra_cheque.cpf_ct02}           ${contra_cheque.senha}    ${contra_cheque.pesquisa}
    E clico na opção "Ver extrato"
    Então visualizo um FAQ 			                      ${mensagem.faq_ajuda}
    E visualizo as opções "Conta Corrente", "Cartões", "Investimentos", "Cashback" e "Poupa pra Mim"