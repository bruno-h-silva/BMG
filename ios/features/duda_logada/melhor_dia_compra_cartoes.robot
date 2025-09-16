*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${melhor_dia_compras_cartoes}                    ${duda.melhor_dia_compras_cartoes}
${mensagem}                 	                 ${duda.melhor_dia_compras_cartoes.mensagem}

*** Test Cases ***

CT001 - Validar faq melhor dia de compra dos cartões com cartão
    [Tags]     CT-001   SZERO-1217   bruno.hsilva
    Dado que realizei uma pesquisa na duda         ${melhor_dia_compras_cartoes.cpf}     ${melhor_dia_compras_cartoes.senha}    ${melhor_dia_compras_cartoes.pesquisar}  
    Então visualizo um FAQ  		       	       ${mensagem.faq}

CT002 - Validar faq melhor dia de compra dos cartões sem cartão
    [Tags]     CT-002   SZERO-1218   bruno.hsilva
    Dado que realizei uma pesquisa na duda         ${melhor_dia_compras_cartoes.cpf_sem_cartao}     ${melhor_dia_compras_cartoes.senha}    ${melhor_dia_compras_cartoes.pesquisar}  
    Então visualizo um FAQ  		       	       ${mensagem.faq_sem_cartao}