*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${loja_virtual}				    ${duda.loja_virtual}
${mensagem}				        ${duda.loja_virtual.mensagem}	

*** Test Cases ***

CT002 - Validar FAQ loja virtual
    [Tags]     CT-002   SZERO-954   vinicius.franca
    Dado que realizei uma pesquisa na duda                           ${loja_virtual.cpf_ct02}     ${loja_virtual.senha}    ${loja_virtual.pesquisar_loja_virtual}
    Então visualizo um FAQ                                           ${mensagem.faq_loja_virtual}

CT003 - Validar ir para loja virtual
    [Tags]     CT-003   SZERO-956   vinicius.franca
    Dado que realizei uma pesquisa na duda                           ${loja_virtual.cpf_ct03}     ${loja_virtual.senha}    ${loja_virtual.pesquisar_loja_virtual}
    Então sou redirecionado para a funcionalidade de Loja Virtual

CT004 - Validar saiba mais para loja virtual
    [Tags]     CT-004   SZERO-963   leonardo.mesquita
    Dado que realizei uma pesquisa na duda                           ${loja_virtual.cpf_ct04}     ${loja_virtual.senha}    ${loja_virtual.pesquisar_loja_virtual}
    Então sou redirecionado para a url da loja virtual               ${loja_virtual.url}