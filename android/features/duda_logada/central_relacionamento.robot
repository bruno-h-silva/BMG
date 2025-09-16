*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${central_relacionamento}				${duda.central_relacionamento}
${mensagem}				                ${duda.central_relacionamento.mensagem}	

*** Test Cases ***
CT001 - Validar faq central de relacionamento
    [Tags]     CT-001   SZERO-932   renan.bortoletto
    Dado que realizei uma pesquisa na duda                       ${central_relacionamento.cpf}     ${central_relacionamento.senha}    ${central_relacionamento.pesquisar_central_relacionamento}  
    Então visualizo um FAQ	                                     ${mensagem.faq}
