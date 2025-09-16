*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${loja_virtual}				    ${duda.loja_virtual}
${mensagem}				        ${duda.loja_virtual.mensagem}	

*** Test Cases ***
CT001 - Validar texto hint loja virtual
    [Tags]     CT-001   SZERO-1372   bruno.hsilva
    Dado que realizei uma pesquisa na duda                           ${loja_virtual.cpf}     ${loja_virtual.senha}    ${loja_virtual.pesquisar_loja_virtual}  
    E clico no hint ao lado da FAQ
    Então visualizo um FAQ                   		  	             ${mensagem.faq}

CT002 - Validar FAQ loja virtual
    [Tags]     CT-002   SZERO-1371   bruno.hsilva
    Dado que realizei uma pesquisa na duda                           ${loja_virtual.cpf}     ${loja_virtual.senha}    ${loja_virtual.pesquisar_loja_virtual}  
    Então visualizo a mensagem                                       ${mensagem.faq_inicial}    

CT003 - Validar ir para loja virtual
    [Tags]     CT-003   SZERO-1373   bruno.hsilva
    Dado que realizei uma pesquisa na duda                           ${loja_virtual.cpf}     ${loja_virtual.senha}    ${loja_virtual.pesquisar_loja_virtual}  
    Quando clico em ir para loja virtual
    Então sou redirecionado para a funcionalidade de Loja Virtual

CT004 - Validar saiba mais para loja virtual
    [Tags]     CT-004   SZERO-1374   leonardo.mesquita
    Dado que realizei uma pesquisa na duda                           ${loja_virtual.cpf}     ${loja_virtual.senha}    ${loja_virtual.pesquisar_loja_virtual}  
    Quando clico em saiba mais
    Então sou redirecionado para a url                  	         ${loja_virtual.url}