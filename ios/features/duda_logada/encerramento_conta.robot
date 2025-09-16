*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${encerramento_conta}				${duda.encerramento_conta}
${mensagem}				            ${duda.encerramento_conta.mensagem}	

*** Test Cases ***
CT001 - Validar faq encerramento de conta
    [Tags]     CT-001   SZERO-1384   bruno.hsilva
    Dado que realizei uma pesquisa na duda                           ${encerramento_conta.cpf}     ${encerramento_conta.senha}    ${encerramento_conta.pesquisar_encerramento_conta}  
    Então visualizo um FAQ                   		  	             ${mensagem.faq}

CT002 - Validar faq quero cancelar mesmo assim
    [Tags]     CT-002   SZERO-1385   bruno.hsilva
    Dado que realizei uma pesquisa na duda                           ${encerramento_conta.cpf}     ${encerramento_conta.senha}    ${encerramento_conta.pesquisar_encerramento_conta}  
    Quando clico em quero cancelar mesmo assim
    Então visualizo um FAQ                   		  	             ${mensagem.faq_explicacao}

CT003 - Validar redirecionamento cancelar conta
    [Tags]     CT-003   SZERO-1386   bruno.hsilva
    Dado que realizei uma pesquisa na duda                           ${encerramento_conta.cpf}     ${encerramento_conta.senha}    ${encerramento_conta.pesquisar_encerramento_conta}  
    Quando clico em quero cancelar mesmo assim
    E clico em "Cancelar conta"
    Então sou redirecionado para a tela                   		     ${encerramento_conta.tela_encerramento_conta}

CT004 - Validar quero falar com alguém em encerramento de conta
    [Tags]     CT-004   SZERO-1387   bruno.hsilva
    Dado que realizei uma pesquisa na duda                           ${encerramento_conta.cpf}     ${encerramento_conta.senha}    ${encerramento_conta.pesquisar_encerramento_conta}  
    Quando clico em quero falar com alguem
    Então a Duda me direciona para o atendimento humano pelo WhatsApp

