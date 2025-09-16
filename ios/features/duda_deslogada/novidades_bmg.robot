*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${novidades_bmg}        ${duda_deslogada.novidades_bmg}
${mensagem}             ${duda_deslogada.novidades_bmg.mensagem}
${link}                 ${duda_deslogada.novidades_bmg.url}

*** Test Cases ***
CT01 - Validar faq em novidades bmg
    [Tags]     CT-001    SZERO-2596    bruno.hsilva
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    Então visualizo a FAQ    ${mensagem.novidades_bmg}

CT02 - Validar faq saque aniversário FGTS em novidades bmg
    [Tags]     CT-002    SZERO-2573    bruno.hsilva
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    E clico em "Saque Aniversário FGTS" da duda deslogada
    Então visualizo a FAQ    ${mensagem.saque_aniversario_fgts}

CT03 - Validar pedir saque aniversário FGTS em novidades bmg
    [Tags]     CT-003    SZERO-2574    bruno.hsilva
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    E clico em "Saque Aniversário FGTS" da duda deslogada
    E clico em "Pedir Saque Aniversário FGTS" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.whatsapp}

CT04 - Validar perguntas frequentes saque aniversário FGTS em novidades bmg
    [Tags]     CT-004    SZERO-2575    bruno.hsilva
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    E clico em "Saque Aniversário FGTS" da duda deslogada
    E clico em "Perguntas frequentes" da duda deslogada com swipe
    Então a Duda me redireciona para a URL    ${link.perguntas_frequentes}

CT05 - Validar faq open finance em novidades bmg
    [Tags]     CT-005    SZERO-2576  bruno.hsilva
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    E clico em "Open Finance" da duda deslogada
    Então visualizo a FAQ    ${mensagem.open_finance}

CT06 - Validar aproveitar benefícios open finance em novidades bmg
    [Tags]     CT-006    SZERO-2577  bruno.hsilva
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    E clico em "Open Finance" da duda deslogada
    E clico em "Aproveitar benefícios" da duda deslogada com swipe
    Então a Duda me redireciona para a URL    ${link.aproveitar_beneficios}

CT07 - Validar saber mais open finance em novidades bmg
    [Tags]     CT-007    SZERO-2578  bruno.hsilva
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    E clico em "Open Finance" da duda deslogada
    E clico em "Saber mais" da duda deslogada com swipe
    Então a Duda me redireciona para a URL    ${link.saber_mais_open_finance}

CT08 - Validar faq bmg chip em novidades bmg
    [Tags]     CT-008    SZERO-2579  bruno.hsilva
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    E clico em "Bmg Chip" da duda deslogada
    Então visualizo a FAQ    ${mensagem.bmg_chip}

CT09 - Validar abrir minha conta digital bmg chip em novidades bmg
    [Tags]     CT-009    SZERO-2580  bruno.hsilva
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    E clico em "Bmg Chip" da duda deslogada
    E clico em "Abrir minha conta digital" da duda deslogada com swipe
    Então sou direcionado para a tela de Identificação

CT10 - Validar conhecer planos pré-pagos bmg chip em novidades bmg
    [Tags]     CT-010    SZERO-2581  bruno.hsilva
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    E clico em "Bmg Chip" da duda deslogada
    E clico em "Conhecer planos Pré-Pagos" da duda deslogada com swipe
    Então a Duda me redireciona para a URL    ${link.conhecer_planos_pre_pagos}

CT11 - Validar faq desconto farmácia em novidades bmg
    [Tags]     CT-011    SZERO-2582  bruno.hsilva
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    E clico em "Desconto farmácia" da duda deslogada
    Então visualizo a FAQ    ${mensagem.desconto_farmacia}

CT12 - Validar veja o regulamento desconto farmácia em novidades bmg
    [Tags]     CT-012    SZERO-2583  bruno.hsilva
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    E clico em "Desconto farmácia" da duda deslogada
    E clico em "Veja o regulamento" da duda deslogada com swipe
    Então a Duda me redireciona para a URL    ${link.veja_regulamento}

CT13 - Validar faq conhecer cartões bmg desconto farmácia em novidades bmg
    [Tags]     CT-013    SZERO-2584  bruno.hsilva
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    E clico em "Desconto farmácia" da duda deslogada
    E clico em "Conhecer cartões Bmg" da duda deslogada com swipe
    Então visualizo a FAQ    ${mensagem.conhecer_cartao_bmg}

CT14 - Validar faq cadeira cativa Arena MRV em novidades bmg
    [Tags]     CT-014    SZERO-2585  bruno.hsilva
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    E clico em "Cadeira Cativa Arena MRV" da duda deslogada
    Então visualizo a FAQ    ${mensagem.cadeira_cativa_arena_mrv}

CT15 - Validar abrir minha conta Galo Bmg cadeira cativa Arena MRV em novidades bmg
    [Tags]     CT-015    SZERO-2597  bruno.hsilva
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    E clico em "Cadeira Cativa Arena MRV" da duda deslogada
    E clico em "Abrir minha conta Galo Bmg" da duda deslogada com swipe
    Então a Duda me redireciona para a URL    ${link.abrir_conta_galo_bmg}

CT16 - Validar tire suas dúvidas cadeira cativa Arena MRV em novidades bmg
    [Tags]     CT-016    SZERO-2587  bruno.hsilva
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    E clico em "Cadeira Cativa Arena MRV" da duda deslogada
    E clico em "Tire suas dúvidas" da duda deslogada com swipe
    Então a Duda me redireciona para a URL    ${link.tire_suas_duvidas_galo_bmg}

CT17 - Validar faq sócio torcedor Galo em novidades bmg
    [Tags]     CT-017    SZERO-2588  bruno.hsilva
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    E clico em "Sócio Torcedor Galo" da duda deslogada
    Então visualizo a FAQ    ${mensagem.socio_torcedor_galo}

CT18 - Validar abrir minha conta Galo Bmg sócio torcedor Galo em novidades bmg
    [Tags]     CT-018    SZERO-2589  bruno.hsilva
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    E clico em "Sócio Torcedor Galo" da duda deslogada
    E clico em "Abrir minha conta Galo Bmg" da duda deslogada com swipe
    Então a Duda me redireciona para a URL    ${link.abrir_conta_galo_bmg}

CT19 - Validar saber mais sócio torcedor Galo em novidades bmg
    [Tags]     CT-019    SZERO-2590  bruno.hsilva
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    E clico em "Sócio Torcedor Galo" da duda deslogada
    E clico em "Saber mais" da duda deslogada com swipe
    Então a Duda me redireciona para a URL    ${link.saber_mais_galo_bmg}

CT20 - Validar tire suas dúvidas sócio torcedor Galo em novidades bmg
    [Tags]     CT-020    SZERO-2591  bruno.hsilva
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    E clico em "Sócio Torcedor Galo" da duda deslogada
    E clico em "Tire suas dúvidas" da duda deslogada com swipe
    Então a Duda me redireciona para a URL    ${link.tire_suas_duvidas_socio_galo}

CT21 - Validar loja do Galo sócio torcedor Galo em novidades bmg
    [Tags]     CT-021    SZERO-2592  bruno.hsilva
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    E clico em "Sócio Torcedor Galo" da duda deslogada
    E clico em "Loja do Galo" da duda deslogada com swipe
    Então a Duda me redireciona para a URL    ${link.loja_galo}

CT22 - Validar faq fala duda em novidades bmg
    [Tags]     CT-022    SZERO-2593  bruno.hsilva
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    E clico em "Fala, Duda!" da duda deslogada
    Então visualizo a FAQ    ${mensagem.fala_duda}

CT23 - Validar conhecer o fala duda em novidades bmg
    [Tags]     CT-023    SZERO-2594  bruno.hsilva
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    E clico em "Fala, Duda!" da duda deslogada
    E clico em "Conhecer o Fala, Duda!" da duda deslogada com swipe
    Então a Duda me redireciona para a URL    ${link.fala_duda}

CT24 - Validar faq vozão Bmg em novidades bmg
    [Tags]     CT-024    SZERO-2598  bruno.hsilva
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    E clico em "Vozão Bmg" da duda deslogada
    Então visualizo a FAQ    ${mensagem.vozao_bmg}

CT25 - Validar abrir minha conta Galo Bmg cadeira cativa Arena MRV em novidades bmg
    [Tags]     CT-025    AUT-93  vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    E clico em "Cadeira Cativa Arena MRV" da duda deslogada
    E clico em "Abrir minha conta Galo Bmg" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.galo}