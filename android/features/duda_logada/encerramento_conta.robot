*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${encerramento_conta}				${duda.encerramento_conta}
${mensagem}				            ${duda.encerramento_conta.mensagem}	

*** Test Cases ***
CT001 - Validar faq encerramento de conta
    [Tags]     CT-001   SZERO-947   leonardo.mesquita
    Dado que realizei uma pesquisa na duda                           ${encerramento_conta.cpf1}     ${encerramento_conta.senha}    ${encerramento_conta.pesquisar_encerramento_conta}  
    Então visualizo um FAQ                   		  	             ${mensagem.faq}

CT002 - Validar faq quero cancelar mesmo assim
    [Tags]     CT-002   SZERO-948   leonardo.mesquita
    Dado que realizei uma pesquisa na duda                           ${encerramento_conta.cpf2}     ${encerramento_conta.senha}    ${encerramento_conta.pesquisar_encerramento_conta}  
    Quando clico no botão                                 		     ${encerramento_conta.quero_cancelar_mesmo_assim}
    Então visualizo um FAQ                   		  	             ${mensagem.faq_explicacao}

CT003 - Validar redirecionamento cancelar conta
    [Tags]     CT-003   SZERO-949   leonardo.mesquita
    Dado que realizei uma pesquisa na duda                           ${encerramento_conta.cpf3}     ${encerramento_conta.senha}    ${encerramento_conta.pesquisar_encerramento_conta}  
    Quando clico no botão                                 		     ${encerramento_conta.quero_cancelar_mesmo_assim}
    E clico em "Cancelar conta"
    Então sou redirecionado para a tela                   		     ${encerramento_conta.tela_encerramento_conta}

CT004 - Validar quero falar com alguém em encerramento de conta
    [Tags]     CT-004   SZERO-950   leonardo.mesquita
    Dado que realizei uma pesquisa na duda                           ${encerramento_conta.cpf4}     ${encerramento_conta.senha}    ${encerramento_conta.pesquisar_encerramento_conta}  
    Quando clico no botão                                 		     ${encerramento_conta.quero_falar_alguem}
    Então a Duda me direciona para o atendimento humano pelo WhatsApp

