*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${agendamentos}                ${duda.agendamentos}
${mensagem}                    ${duda.agendamentos.mensagem}

*** Test Cases ***
CT01 - Validar Ver agendamentos + Não possuo agendamentos nos últimos 7 dias
    [Tags]     CT-001    SZERO-1370    bruno.hsilva
    Dado que realizei uma pesquisa na duda    ${agendamentos.cpf}    ${agendamentos.senha}    ${agendamentos.pesquisar}
    Então visualizo um FAQ    ${mensagem.sem_agendamentos}
