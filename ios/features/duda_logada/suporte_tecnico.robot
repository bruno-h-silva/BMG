*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${suporte_tecnico}            ${duda.suporte_tecnico}
${mensagem}                   ${duda.suporte_tecnico.mensagem}

*** Test Cases ***
CT001 - Validar faq problemas com pix
    [Tags]     CT-001    SZERO-1255    bruno.hsilva
    Dado que realizei uma pesquisa na duda    ${suporte_tecnico.cpf}    ${suporte_tecnico.senha}    ${suporte_tecnico.pesquisar}
    Quando clico em "Problemas com PIX"
    Então visualizo um FAQ    ${mensagem.problemas_pix}

CT002 - Validar falar com BMG problemas com pix
    [Tags]     CT-002    SZERO-1256    bruno.hsilva
    Dado que realizei uma pesquisa na duda    ${suporte_tecnico.cpf}    ${suporte_tecnico.senha}    ${suporte_tecnico.pesquisar}
    Quando clico em "Problemas com PIX"
    E clico em "Falar com o BMG"
    Então sou redirecionado para a funcionalidade Falar com o BMG da Duda Logada

CT003 - Validar reclamações problemas com pix
    [Tags]     CT-003    SZERO-1257    bruno.hsilva
    Dado que realizei uma pesquisa na duda    ${suporte_tecnico.cpf}    ${suporte_tecnico.senha}    ${suporte_tecnico.pesquisar}
    Quando clico em "Problemas com PIX"
    E clico em "Reclamações"
    Então sou redirecionado para a funcionalidade Reclamações da Duda Logada

CT004 - Validar faq problemas com app
    [Tags]     CT-004    SZERO-1258    bruno.hsilva
    Dado que realizei uma pesquisa na duda    ${suporte_tecnico.cpf}    ${suporte_tecnico.senha}    ${suporte_tecnico.pesquisar}
    Quando clico em "Problemas com app"
    Então visualizo a FAQ dizendo o que fazer caso eu esteja com problemas no meu app

CT005 - Validar falar com atendente em problemas com app
    [Tags]     CT-005    SZERO-1259    bruno.hsilva
    Dado que realizei uma pesquisa na duda    ${suporte_tecnico.cpf}    ${suporte_tecnico.senha}    ${suporte_tecnico.pesquisar}
    Quando clico em "Problemas com app"
    E clico em "Falar com atendente"
    Então sou redirecionado a Transbordo Humano da Duda Logada    ${mensagem.transbordo}

CT006 - Validar dicas de segurança em suporte técnico
    [Tags]     CT-006    SZERO-1260    bruno.hsilva
    Dado que realizei uma pesquisa na duda    ${suporte_tecnico.cpf}    ${suporte_tecnico.senha}    ${suporte_tecnico.pesquisar}
    Quando clico em "Dicas de segurança"
    Então sou redirecionado para a url    ${suporte_tecnico.url}

CT007 - Validar falar com atendente em suporte técnico
    [Tags]     CT-007    SZERO-1261    bruno.hsilva
    Dado que realizei uma pesquisa na duda    ${suporte_tecnico.cpf}    ${suporte_tecnico.senha}    ${suporte_tecnico.pesquisar}
    Quando clico em "Falar com atendente"
    Então sou redirecionado a Transbordo Humano da Duda Logada    ${mensagem.transbordo}

CT008 - Validar faq atendimento presencial
    [Tags]     CT-008    SZERO-1262    bruno.hsilva
    Dado que realizei uma pesquisa na duda    ${suporte_tecnico.cpf}    ${suporte_tecnico.senha}    ${suporte_tecnico.pesquisar}
    Quando clico em "Atendimento presencial"
    Então visualizo um FAQ    ${mensagem.atendimento_presencial}

CT009 - Validar buscar agência ou loja em atendimento presencial
    [Tags]     CT-009    SZERO-1263    bruno.hsilva
    Dado que realizei uma pesquisa na duda    ${suporte_tecnico.cpf}    ${suporte_tecnico.senha}    ${suporte_tecnico.pesquisar}
    Quando clico em "Atendimento presencial"
    E clico em "Buscar agência ou loja"
    Então sou redirecionado para a url    ${suporte_tecnico.url}
