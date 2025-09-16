*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${pagamento_loterica}	    ${duda.pagamento_loterica}
${mensagem}				    ${duda.pagamento_loterica.mensagem}	

*** Test Cases ***
CT001 - Validar faq Pagamento lotérica
    [Tags]     CT-001   SZERO-1249   bruno.hsilva
    Dado que realizei uma pesquisa na duda                       ${pagamento_loterica.cpf}     ${pagamento_loterica.senha}    ${pagamento_loterica.pesquisa}  
    Então visualizo um FAQ	                                     ${mensagem.faq}

CT002 - Validar informação pagamento lotérica
    [Tags]     CT-002   SZERO-1246   bruno.hsilva
    Dado que realizei uma pesquisa na duda                       ${pagamento_loterica.cpf}     ${pagamento_loterica.senha}    ${pagamento_loterica.pesquisa}  
    Quando clico em avaliar informacao
    Então visualizo a mensagem                                   ${mensagem.pesquisa_satisfacao}

CT003 - Validar hint texto pagamento lotérica
    [Tags]     CT-003   SZERO-1247   bruno.hsilva
    Dado que realizei uma pesquisa na duda                       ${pagamento_loterica.cpf}     ${pagamento_loterica.senha}    ${pagamento_loterica.pesquisa}  
    Quando clico no hint
    Então visualizo a mensagem                                   ${mensagem.faq_hint}

CT004 - Validar Pagamento lotérica - Site CAIXA
    #CENÁRIO NÃO FUNCIONAL
    [Tags]     CT-004   SZERO-1248   bruno.hsilva
    Dado que realizei uma pesquisa na duda                       ${pagamento_loterica.cpf}     ${pagamento_loterica.senha}    ${pagamento_loterica.pesquisa}  
    Quando clico em “Site CAIXA"
    Então sou redirecionado para a url                           ${pagamento_loterica.url}