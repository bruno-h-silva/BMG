*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${conta_digital}                        ${duda.conta_digital}
${mensagem}                 	        ${duda.conta_digital.mensagem}

*** Test Cases ***
CT001 - Validar FAQ Conta digital
    [Tags]     CT-001   SZERO-988   renan.bortoletto
    Dado que realizei uma pesquisa na duda         ${conta_digital.cpf_ct001}     ${conta_digital.senha}    ${conta_digital.pesquisa}
    Então visualizo um FAQ 			               ${mensagem.faq}

CT002 - Validar Ver minha conta Conta digital
    [Tags]     CT-002   SZERO-992    renan.bortoletto
    Dado que realizei uma pesquisa na duda         	       			${conta_digital.cpf_ct002}     ${conta_digital.senha}    ${conta_digital.pesquisa}
    E seleciono a opção "Ver minha conta"
    E sou direcionado para o fluxo de Resumo da Conta dentro da Duda
    Então visualizo informações da conta como por exemplo saldo disponível, Poupa pra mim, investimentos, entre outros