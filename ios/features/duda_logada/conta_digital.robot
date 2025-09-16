*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${conta_digital}                        ${duda.conta_digital}
${mensagem}                 	        ${duda.conta_digital.mensagem}

*** Test Cases ***

CT001 - Validar FAQ Conta digital
    [Tags]     CT-001   SZERO-1178   bruno.hsilva
    Dado que realizei uma pesquisa na duda         ${conta_digital.cpf_ct01}     ${conta_digital.senha}    ${conta_digital.pesquisa}  
    Então visualizo um FAQ 			               ${mensagem.faq}

CT002 - Validar Ver minha conta Conta digital
    [Tags]     CT-002   SZERO-1623    vinicius.franca
    Dado que realizei uma pesquisa na duda         	       			${conta_digital.cpf_ct02}     ${conta_digital.senha}    ${conta_digital.pesquisa}
    Quando seleciono a opção "Ver minha conta"
    E sou direcionado para o fluxo de Resumo da Conta dentro da Duda		${conta_digital.resumo_conta} 
    Então visualizo informações da conta como por exemplo saldo disponível, Poupa pra mim, investimentos, entre outros