*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${conta_digital}        ${duda_deslogada.conta_digital}
${mensagem}             ${duda_deslogada.conta_digital.mensagem}
${link}                 ${duda_deslogada.conta_digital.url}

*** Test Cases ***
CT01 - Validar faq conhecer os benefícios em conta digital bmg
    [Tags]     CT-001    SZERO-1818    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Conta Digital Bmg" da duda deslogada
    E clico em "Conhecer os benefícios" da duda deslogada
    Então visualizo a FAQ    ${mensagem.conhecer_beneficios}

CT02 - Validar texto hint conhecer os benefícios em conta digital bmg
    [Tags]     CT-002    SZERO-1819    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Conta Digital Bmg" da duda deslogada
    E clico em "Conhecer os benefícios" da duda deslogada
    E clico no hint ao lado da FAQ
    Então visualizo a FAQ    ${mensagem.conhecer_beneficios_hint}

CT03 - Validar redirecionamento abra sua conta em conta digital bmg
    [Tags]     CT-003    SZERO-1825    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Conta Digital Bmg" da duda deslogada
    E clico em "Abra sua conta" da duda deslogada
    Então sou direcionado para a tela de Identificação

CT04 - Validar dúvidas frequentes em conta digital bmg
    [Tags]     CT-004    SZERO-1826    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Conta Digital Bmg" da duda deslogada
    E clico em "Dúvidas frequentes " da duda deslogada
    Então sou redirecionado para a url     ${link.faq_conta_digital}

CT05 - Validar entendi hint conhecer os benefícios em conta digital bmg
    [Tags]     CT-005    SZERO-1820    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Conta Digital Bmg" da duda deslogada
    E clico em "Conhecer os benefícios" da duda deslogada
    E clico no hint ao lado da FAQ
    E clico em "Entendi"
    Então visualizo que o Hint fechou

CT06 - Validar x hint conhecer os benefícios em conta digital bmg
    [Tags]     CT-006    SZERO-1822    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Conta Digital Bmg" da duda deslogada
    E clico em "Conhecer os benefícios" da duda deslogada
    E clico no hint ao lado da FAQ
    E clico no "X" no canto superior direito
    Então visualizo que o Hint fechou

CT07 - Validar avaliar informação conhecer os benefícios em conta digital bmg
    [Tags]     CT-007    SZERO-1823    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Conta Digital Bmg" da duda deslogada
    E clico em "Conhecer os benefícios" da duda deslogada
    E clico em "Avaliar informação"
    Então recebo a FAQ de pesquisa de satisfação

CT08 - Validar menu anterior conhecer os benefícios em conta digital bmg
    [Tags]     CT-008    SZERO-1824    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Conta Digital Bmg" da duda deslogada
    E clico em "Conhecer os benefícios" da duda deslogada
    E clico em "Menu anterior"
    Então visualizo a FAQ    ${mensagem.faq_conta_digital}

CT09 - Validar menu inicial em conta digital bmg
    [Tags]     CT-009    SZERO-1827    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Conta Digital Bmg" da duda deslogada
    E clico em "Menu inicial" da duda deslogada
    Então visualizo a FAQ    ${mensagem.menu_inicial}

CT10 - Validar abra sua conta conhecer os benefícios em conta digital bmg
    [Tags]     CT-010    SZERO-1821    leonardo.mesquita
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Conta Digital Bmg" da duda deslogada
    E clico em "Conhecer os benefícios" da duda deslogada
    E clico em "Abra sua conta" botão da duda deslogada 
    Então sou direcionado para a tela de Identificação