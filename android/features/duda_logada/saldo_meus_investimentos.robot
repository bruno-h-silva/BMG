*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${saldo_meus_investimentos}				${duda.saldo_meus_investimentos}
${mensagem}				                ${duda.saldo_meus_investimentos.mensagem}	

*** Test Cases ***

CT001 - Validar faq saldos dos meus investimentos
    [Tags]     CT-001   SZERO-987   leonardo.mesquita
    Dado que realizei uma pesquisa na duda         	       ${saldo_meus_investimentos.cpf}     ${saldo_meus_investimentos.senha}    ${saldo_meus_investimentos.pesquisa}  
    Então visualizo um FAQ 			                       ${mensagem.faq}
