*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${investir}	            ${duda.investir}
${mensagem}	            ${duda.investir.mensagem}

*** Test Cases ***
CT01 - Validar faq investimentos com perfil de investidor
    [Tags]     CT-001   SZERO-1209   bruno.hsilva
    Dado que realizei uma pesquisa na duda      ${investir.cpf}     ${investir.senha}    ${investir.pesquisar}
    Então visualizo um FAQ    ${mensagem.faq}

CT02 - Validar texto hint investimentos
    [Tags]     CT-002   SZERO-1670   bruno.hsilva
    Dado que realizei uma pesquisa na duda      ${investir.cpf}     ${investir.senha}    ${investir.pesquisar}
    Quando clico no hint
    Então visualizo um FAQ    ${mensagem.hint}

CT03 - Validar quero investir
    [Tags]     CT-003   SZERO-1671   bruno.hsilva
    Dado que realizei uma pesquisa na duda      ${investir.cpf}     ${investir.senha}    ${investir.pesquisar}
    Quando clico na opção "Quero investir" da lista
    Então sou redirecionado para a Home de Invest do app

CT04 - Validar falar no whatsapp investimentos
    [Tags]     CT-004   SZERO-1725   bruno.hsilva
    Dado que realizei uma pesquisa na duda      ${investir.cpf}     ${investir.senha}    ${investir.pesquisar}
    Quando clico na opção "Falar com especialista" da lista
    E clico em "Falar no WhatsApp"
    Então sou redirecionado a Transbordo Humano da Duda Logada    ${mensagem.transbordo}

CT05 - Validar super poup bmg em investimentos
    [Tags]     CT-005   SZERO-1208   bruno.hsilva
    Dado que realizei uma pesquisa na duda      ${investir.cpf}     ${investir.senha}    ${investir.pesquisar}
    Quando clico na opção "Super Poup Bmg" da lista
    Então sou direcionado para a tela de Super Poup Bmg

CT06 - Validar faq falar com especialista investimentos
    [Tags]     CT-006   SZERO-1726   bruno.hsilva
    Dado que realizei uma pesquisa na duda      ${investir.cpf}     ${investir.senha}    ${investir.pesquisar}
    Quando clico na opção "Falar com especialista" da lista
    Então visualizo um FAQ    ${mensagem.especialista}

CT07 - Validar faq investimentos sem perfil de investidor
    [Tags]     CT-007   SZERO-1210   bruno.hsilva
    Dado que realizei uma pesquisa na duda      ${investir.cpf_sem_servico}     ${investir.senha}    ${investir.pesquisar}
    Então devo visualizar a mensagem            ${mensagem.servico_indisponivel}