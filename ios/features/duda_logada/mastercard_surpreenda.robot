*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${mastercard_surpreenda}                    ${duda.mastercard_surpreenda}
${mensagem}                 	            ${duda.mastercard_surpreenda.mensagem}

*** Test Cases ***
CT001 - Validar faq mastercard surpreenda com cartão
    [Tags]     CT-001   SZERO-1299   bruno.hsilva
    Dado que realizei uma pesquisa na duda         	       ${mastercard_surpreenda.cpf}     ${mastercard_surpreenda.senha}    ${mastercard_surpreenda.pesquisa}  
    Então visualizo um FAQ 			                       ${mensagem.faq}

CT002 - Validar como funciona mastercard surpreenda
    [Tags]     CT-002   SZERO-1303   bruno.hsilva
    Dado que realizei uma pesquisa na duda         	       ${mastercard_surpreenda.cpf}     ${mastercard_surpreenda.senha}    ${mastercard_surpreenda.pesquisa}  
    Quando clico em como funciona    
    Então sou redirecionado para a url  			       ${mastercard_surpreenda.url}

CT003 - Validar quero participar mastercard surpreenda
    [Tags]     CT-003   SZERO-1301   bruno.hsilva
    Dado que realizei uma pesquisa na duda         	       ${mastercard_surpreenda.cpf}     ${mastercard_surpreenda.senha}    ${mastercard_surpreenda.pesquisa}  
    Quando clico em quero participar
    Então sou redirecionado para a url  		           ${mastercard_surpreenda.url}

CT004 - Validar saber mais sobre o cartão em mastercard surpreenda
    [Tags]     CT-004   SZERO-1302   vinicius.franca
    Dado que realizei uma pesquisa na duda         	       ${mastercard_surpreenda.cpf_sem_cartao}     ${mastercard_surpreenda.senha}    ${mastercard_surpreenda.pesquisa}  
    Quando clico em "Saber mais sobre o cartão"    
    Então sou redirecionado para a tela  		           ${mastercard_surpreenda.tela_cartões}

CT005 - Validar conhecer parceiros mastercard surpreenda
    [Tags]     CT-005   SZERO-1304   bruno.hsilva
    Dado que realizei uma pesquisa na duda         	       ${mastercard_surpreenda.cpf}     ${mastercard_surpreenda.senha}    ${mastercard_surpreenda.pesquisa}  
    Quando clico em conhecer parceiros
    Então sou redirecionado para a url  		           ${mastercard_surpreenda.url}

CT006 -Validar faq mastercard surpreenda sem cartão
    [Tags]     CT-006   SZERO-1300   bruno.hsilva
    Dado que realizei uma pesquisa na duda         	       ${mastercard_surpreenda.cpf_sem_cartao}     ${mastercard_surpreenda.senha}    ${mastercard_surpreenda.pesquisa}  
    Então visualizo um FAQ 			                       ${mensagem.faq_sem_cartao}
