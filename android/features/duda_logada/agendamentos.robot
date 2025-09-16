*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${agendamentos}                ${duda.agendamentos}
${mensagem}                    ${duda.agendamentos.mensagem}

*** Test Cases ***
CT01 - Validar Ver agendamentos + Não possuo agendamentos nos últimos 7 dias
    [Tags]     CT-001    SZERO-1140    thiago.campos
    Dado que realizei uma pesquisa na duda    ${agendamentos.cpf_ct01}    ${agendamentos.senha}    ${agendamentos.pesquisar}
    Então visualizo um FAQ    ${mensagem.sem_agendamentos}

CT02 - Validar Ver agendamentos - possuo agendamentos nos últimos 7 dias
    [Tags]     CT-002    SZERO-1143    vitor.galinari    core
    Dado que realizei um agendamento    ${agendamentos.cpf_ct02}    ${agendamentos.senha}           
    Quando pesquisar na Duda    ${agendamentos.pesquisar}    
    Então visualizo os agendamentos

