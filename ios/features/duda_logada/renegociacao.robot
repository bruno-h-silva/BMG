*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${renegociacao}				${duda.renegociacao}
${mensagem}				    ${duda.renegociacao.mensagem}	

*** Test Cases ***
# CT001 - Validar faq Renegociação de dívidas
#     [Tags]     CT-001   SZERO-1345   bruno.hsilva
#     Dado que realizei uma pesquisa na duda                       ${renegociacao.cpf}     ${renegociacao.senha}    ${renegociacao.pesquisa}  
#     Então visualizo um FAQ	                                     ${mensagem.faq}

# CT002 - Validar acessar portal de renegociação
#     [Tags]     CT-002   SZERO-1346   bruno.hsilva
#     Dado que realizei uma pesquisa na duda                       ${renegociacao.cpf}     ${renegociacao.senha}    ${renegociacao.pesquisa}  
#     Quando clico em acessar portal
#     Então sou redirecionado para a url                           ${renegociacao.url}
