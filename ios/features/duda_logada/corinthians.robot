*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${corinthians}                     ${duda.corinthians}
${mensagem}                        ${duda.corinthians.mensagem}

*** Test Cases ***
CT01 - Validar FAQ Corinthians
    [Tags]     CT-001    SZERO-1393    bruno.hsilva
    Dado que realizei uma pesquisa na duda    ${corinthians.cpf}    ${corinthians.senha}    ${corinthians.pesquisar}
    Então visualizo um FAQ    ${mensagem.faq_corinthians}

CT02 - Validar Ver opções Corinthians
    [Tags]     CT-002    SZERO-1637    thiago.campos
    Dado que realizei uma pesquisa na duda    ${corinthians.cpf}    ${corinthians.senha}    ${corinthians.pesquisar}
    E clico em "Ver opções"
    Então visualizo o menu Ver opções da Duda Logada

CT03 - Validar Avaliar atendimento Corinthians
    [Tags]     CT-003    SZERO-1638    thiago.campos
    Dado que realizei uma pesquisa na duda    ${corinthians.cpf}    ${corinthians.senha}    ${corinthians.pesquisar}
    E clico em "Avaliar atendimento"
    Então visualizo a pesquisa de satisfação da Duda Logada