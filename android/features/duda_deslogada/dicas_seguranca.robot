*** Settings ***
Resource    ../../resources/base.robot

       
Test Setup        Open App
Test Teardown     Close App

*** Variables ***
${dicas_de_seguranca}        ${duda_deslogada.dicas_de_seguranca}
${mensagem}                  ${duda_deslogada.dicas_de_seguranca.mensagem}

*** Test Cases ***
CT01 - Validar faq cuidado com senha dicas de segurança
    [Tags]     CT-001    SZERO-2107    bruna.aribeiro
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Dicas de segurança" da duda deslogada
    E clico em "Cuidado com senha" da duda deslogada
    Então visualizo a FAQ    ${mensagem.cuidado_senha}

CT02 - Validar faq LGPD dicas de segurança
    [Tags]     CT-002    SZERO-2108    bruna.aribeiro
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Dicas de segurança" da duda deslogada
    E clico em "LGPD" da duda deslogada
    Então visualizo a FAQ    ${mensagem.dicas_lgpd}

CT03 - Validar faq empréstimos falsos dicas de segurança
    [Tags]     CT-003    SZERO-2109    bruna.aribeiro
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Dicas de segurança" da duda deslogada
    E clico em "Empréstimos falsos" da duda deslogada
    Então visualizo a FAQ    ${mensagem.emprestimos_falsos}

CT04 - Validar faq golpe de motoboy dicas de segurança
    [Tags]     CT-004    SZERO-2110    bruna.aribeiro
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Dicas de segurança" da duda deslogada
    E clico em "Golpe do motoboy" da duda deslogada
    Então visualizo a FAQ    ${mensagem.golpe_motoboy}

CT05 - Validar faq perda ou roubo de celular dicas de segurança
    [Tags]     CT-005    SZERO-2111    bruna.aribeiro
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Dicas de segurança" da duda deslogada
    E clico em "Perda ou roubo de celular" da duda deslogada
    Então visualizo a FAQ    ${mensagem.perda_ou_roubo}

CT06 - Validar faq golpe do pix dicas de segurança
    [Tags]     CT-006    SZERO-2112    bruna.aribeiro
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Dicas de segurança" da duda deslogada
    E clico em "Golpe do Pix" da duda deslogada com swipe
    Então visualizo a FAQ    ${mensagem.golpe_do_pix}

CT07 - Validar faq atualize seu antivírus dicas de segurança
    [Tags]     CT-007    SZERO-2104    rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Dicas de segurança" da duda deslogada
    E clico em "Atualize seu antivirus" da duda deslogada
    Então visualizo a FAQ    ${mensagem.atualize_antivirus}

CT08 - Validar faq dicas de segurança
    [Tags]     CT-008    SZERO-2103    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Dicas de segurança" da duda deslogada
    Então visualizo a FAQ    ${mensagem.dicas_seguranca}

CT09 - Validar faq boletos falsos dicas de segurança
    [Tags]     CT-009    SZERO-2105    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Dicas de segurança" da duda deslogada
    E clico em "Boletos falsos" da duda deslogada
    Então visualizo a FAQ    ${mensagem.fraude_boletos}

CT10 - Validar faq cuidado com links do Whats dicas de segurança
    [Tags]     CT-010    SZERO-2106    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Dicas de segurança" da duda deslogada
    E clico em "Cuidado com links do Whats" da duda deslogada
    Então visualizo a FAQ    ${mensagem.golpe_whatsapp}