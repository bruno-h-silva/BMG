*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
# massa cenários positivos
${cdb}              ${duda.cdb}
${mensagem}         ${duda.cdb.mensagem}

*** Test Cases ***
CT01 - Validar visualizacão faq cdb super poup
    [Tags]     CT-001    SZERO-204    thales_pavao duda_logada duda_logada_investimentos
    Dado que realizei uma pesquisa na duda                               ${cdb.cpf1}      ${cdb.senha}    ${cdb.pesquisar_super_poup}                     
    Então visualizo um FAQ                                               ${mensagem.faq_super_poup}

CT02 - Validar opcao de finalizar
    [Tags]     CT-002    SZERO-207    renan.bortoletto  duda_logada duda_logada_investimentos
    Dado que realizei uma pesquisa na duda                               ${cdb.cpf2}      ${cdb.senha}    ${cdb.pesquisar_super_poup}  
    Quando clico na opção "finalizar"                
    Então visualizo um FAQ                                               ${mensagem.despedida_duda}

CT03 - Validar opcao de conhecer outros investimentos
    [Tags]     CT-003    SZERO-205    renan.bortoletto  duda_logada duda_logada_investimentos
    Dado que realizei uma pesquisa na duda                               ${cdb.cpf3}      ${cdb.senha}    ${cdb.pesquisar_super_poup} 
    Quando clico no botão "outros investimentos"
    Então devo visualizar a mensagem                                     ${mensagem.investimentos_em_destaque}

CT04 - Validar opcao de voltar ao menu principal
    [Tags]     CT-004    SZERO-206    renan.bortoletto  duda_logada duda_logada_investimentos
    Dado que realizei uma pesquisa na duda                               ${cdb.cpf4}      ${cdb.senha}    ${cdb.pesquisar_super_poup} 
    Quando clico no botão "voltar ao menu principal"
    Então devo visualizar o menu principal      

CT05 - Validar visualizacão faq CDB Pos e Pre
    [Tags]     CT-005    SZERO-206    thales_pavao duda_logada duda_logada_investimentos
    Dado que realizei uma pesquisa na duda                               ${cdb.cpf5}      ${cdb.senha}    ${cdb.pesquisar_CDB_Pos_e_Pre} 
    Então visualizo um FAQ                                               ${mensagem.faq_CDB_Pos_e_Pre} 

CT06 - Validar opcao de voltar ao menu principal a partir do CDB Pos e Pre
    [Tags]     CT-006    SZERO-209    thales_pavao duda_logada duda_logada_investimentos
    Dado que realizei uma pesquisa na duda                               ${cdb.cpf6}      ${cdb.senha}    ${cdb.pesquisar_CDB_Pos_e_Pre} 
    Quando clico no botão "voltar ao menu principal"
    Então devo visualizar o menu principal                         