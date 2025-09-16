*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${melhor_dia_compras_cartoes}                    ${duda.melhor_dia_compras_cartoes}
${mensagem}                 	                 ${duda.melhor_dia_compras_cartoes.mensagem}

*** Test Cases ***
CT001 - Validar faq melhor dia de compra dos cartões com cartão
    [Tags]     CT-001   SZERO-1071   leonardo.mesquita
    Dado que realizei uma pesquisa na duda         ${melhor_dia_compras_cartoes.cpf_ct01}     ${melhor_dia_compras_cartoes.senha}    ${melhor_dia_compras_cartoes.pesquisar}
    Então visualizo um FAQ com cartao melhor dia de compra

CT002 - Validar faq melhor dia de compra dos cartões sem cartão
    [Tags]     CT-002   SZERO-1077   leonardo.mesquita
    Dado que realizei uma pesquisa na duda         ${melhor_dia_compras_cartoes.cpf_sem_cartao_ct02}     ${melhor_dia_compras_cartoes.senha}    ${melhor_dia_compras_cartoes.pesquisar}
    Então visualizo um FAQ sem cartao melhor dia de compra