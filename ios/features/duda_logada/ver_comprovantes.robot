*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables *** 
${ver_comprovantes}                  ${duda.ver_comprovantes}
${mensagem}                          ${duda.ver_comprovantes.mensagem}

*** Test Cases ***
CT01 - Validar faq sem comprovantes em ver comprovantes
    [Tags]     CT-001    SZERO-2008    thiago.campos
    Dado que realizei uma pesquisa na duda    ${ver_comprovantes.cpf1}    ${ver_comprovantes.senha}    ${ver_comprovantes.pesquisar}
    Então visualizo a FAQ    ${mensagem.informe_periodo}

CT02 - Validar últimos 15 dias sem comprovantes em ver comprovantes
    [Tags]     CT-002    SZERO-2009    thiago.campos
    Dado que realizei uma pesquisa na duda    ${ver_comprovantes.cpf2}    ${ver_comprovantes.senha}    ${ver_comprovantes.pesquisar}
    Quando clico no botão Últimos 15 dias
    Então visualizo a FAQ    ${mensagem.sem_comprovante}

CT03 - Validar últimos 30 dias sem comprovantes em ver comprovantes
    [Tags]     CT-003    SZERO-2011    thiago.campos
    Dado que realizei uma pesquisa na duda    ${ver_comprovantes.cpf3}    ${ver_comprovantes.senha}    ${ver_comprovantes.pesquisar}
    Quando clico no botão Últimos 30 dias
    Então visualizo a FAQ    ${mensagem.sem_comprovante}

CT04 - Validar outra data sem comprovantes em ver comprovantes
    [Tags]     CT-004    SZERO-2012    thiago.campos
    Dado que realizei uma pesquisa na duda    ${ver_comprovantes.cpf4}    ${ver_comprovantes.senha}    ${ver_comprovantes.pesquisar}
    Quando clico no botão Outra data
    E seleciono uma data no calendário
    Então visualizo a FAQ    ${mensagem.sem_comprovante}

CT05 - Validar cancelar em ver comprovantes
    [Tags]     CT-005    SZERO-2010    thiago.campos
    Dado que realizei uma pesquisa na duda    ${ver_comprovantes.cpf5}    ${ver_comprovantes.senha}    ${ver_comprovantes.pesquisar}
    Quando clico no botão Cancelar
    Então visualizo a FAQ    ${mensagem.busca_cancelada}
    E visualizo o menu inicial da Duda Logada

CT06 - Validar faq com comprovantes em ver comprovantes
    [Tags]     CT-006    SZERO-2013    thiago.campos
    Dado que realizei uma pesquisa na duda    ${ver_comprovantes.cpf_com_comprovantes}    ${ver_comprovantes.senha}    ${ver_comprovantes.pesquisar}
    Então visualizo todos meus comprovantes nos últimos 3 dias

CT07 - Validar últimos 15 dias com comprovantes em ver comprovantes
    [Tags]     CT-007    SZERO-2014    thiago.campos
    Dado que realizei uma pesquisa na duda    ${ver_comprovantes.cpf_com_comprovantes}    ${ver_comprovantes.senha}    ${ver_comprovantes.pesquisar}
    Quando clico no botão Últimos 15 dias
    Então visualizo todos meus comprovantes nos últimos 15 dias

CT08 - Validar últimos 30 dias com comprovantes em ver comprovantes
    [Tags]     CT-008    SZERO-2015    thiago.campos
    Dado que realizei uma pesquisa na duda    ${ver_comprovantes.cpf_com_comprovantes}    ${ver_comprovantes.senha}    ${ver_comprovantes.pesquisar}
    Quando clico no botão Últimos 30 dias
    Então visualizo todos meus comprovantes nos últimos 30 dias

CT09 - Validar outra data com comprovantes em ver comprovantes
    [Tags]     CT-009    SZERO-2016    thiago.campos
    Dado que realizei uma pesquisa na duda    ${ver_comprovantes.cpf_com_comprovantes}    ${ver_comprovantes.senha}    ${ver_comprovantes.pesquisar}
    Quando clico no botão Outra data
    E seleciono uma data no calendário
    Então visualizo todos meus comprovantes no período informado

CT10 - Validar comprovante com comprovantes em ver comprovantes
    [Tags]     CT-010    SZERO-2017    thiago.campos
    Dado que realizei uma pesquisa na duda    ${ver_comprovantes.cpf_com_comprovantes}    ${ver_comprovantes.senha}    ${ver_comprovantes.pesquisar}
    Quando clico em um comprovante
    Então visualizo o comprovante da minha transação feita

CT11 - Validar compartilhar com comprovantes em ver comprovantes
    [Tags]     CT-011    SZERO-2018    thiago.campos
    Dado que realizei uma pesquisa na duda    ${ver_comprovantes.cpf_com_comprovantes}    ${ver_comprovantes.senha}    ${ver_comprovantes.pesquisar}
    Quando clico em um comprovante
    E clico em "Compartilhar"
    Então visualizo as redes sociais nas quais posso compartilhar meu comprovante