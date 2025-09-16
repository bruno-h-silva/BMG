*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${consultar_saldo}                        ${duda.consultar_saldo}
${mensagem}                 	          ${duda.consultar_saldo.mensagem}

*** Test Cases ***

CT001 - Validar faq consultar saldo
    [Tags]     CT-001   SZERO-1038   leonardo.mesquita
    Dado que realizei uma pesquisa na duda         	   				                ${consultar_saldo.cpf}     ${consultar_saldo.senha}    ${consultar_saldo.pesquisar}  	    
    Então visualizo uma mensagem informando meu saldo em conta corrente atual		${mensagem.saldo_conta_corrente}
    E visualizo o menu final da Duda Logada
