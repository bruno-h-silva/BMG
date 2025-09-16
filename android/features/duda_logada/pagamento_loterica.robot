*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${pagamento_loterica}	    ${duda.pagamento_loterica}
${mensagem}				    ${duda.pagamento_loterica.mensagem}	

*** Test Cases ***
CT001 - Validar faq Pagamento lotérica
    [Tags]     CT-001   SZERO-1114   vinicius.franca
    Dado que realizei uma pesquisa na duda                       ${pagamento_loterica.cpf}     ${pagamento_loterica.senha}    ${pagamento_loterica.pesquisa}  
    Então visualizo um FAQ	                                     ${mensagem.faq}

CT002 - Validar informação pagamento lotérica
    [Tags]     CT-002   SZERO-1111   vinicius.franca
    Dado que realizei uma pesquisa na duda                       ${pagamento_loterica.cpf2}     ${pagamento_loterica.senha}    ${pagamento_loterica.pesquisa}  
    Quando clico na opção "Avaliar informação" Button
    Então visualizo a mensagem                                   ${mensagem.pesquisa_satisfacao}

CT004 - Validar Pagamento lotérica - Site CAIXA
    [Tags]     CT-004   SZERO-1113   vinicius.franca
    Dado que realizei uma pesquisa na duda                       ${pagamento_loterica.cpf4}     ${pagamento_loterica.senha}    ${pagamento_loterica.pesquisa}  
    Quando clico em “Site CAIXA"                                 ${pagamento_loterica.site_caixa}
    Então sou redirecionado para a url                           ${pagamento_loterica.url}

CT005 - Validar Pagamento lotérica - Encontrar lotérica
    [Tags]     CT-005   SZERO-1633   thiago.campos
    Dado que realizei uma pesquisa na duda                       ${pagamento_loterica.cpf5}     ${pagamento_loterica.senha}    ${pagamento_loterica.pesquisa}  
    Quando clico no botão com Swipe                              ${pagamento_loterica.encontrar_loterica}
    Então sou redirecionado para a url                           ${pagamento_loterica.url2}