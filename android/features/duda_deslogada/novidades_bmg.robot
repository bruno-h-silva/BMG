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
    [Tags]     CT-001    SZERO-2360  rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    Então visualizo a FAQ    ${mensagem.novidades_bmg}

CT02 - Validar faq saque aniversário FGTS em novidades bmg
    [Tags]     CT-002    SZERO-2337  rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    E clico em "Saque Aniversário FGTS" da duda deslogada
    Então visualizo a FAQ    ${mensagem.saque_aniversario_fgts}

CT03 - Validar pedir saque aniversário FGTS em novidades bmg
    [Tags]     CT-003    SZERO-2338  rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    E clico em "Saque Aniversário FGTS" da duda deslogada
    E clico em "Pedir Saque Aniversário FGTS" da duda deslogada
    Então sou redirecionado para a url    ${link.whatsapp}

CT04 - Validar perguntas frequentes saque aniversário FGTS em novidades bmg
    [Tags]     CT-004    SZERO-2339  rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    E clico em "Saque Aniversário FGTS" da duda deslogada
    E clico em "Perguntas frequentes" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.perguntas_frequentes}

CT05 - Validar faq open finance em novidades bmg
    [Tags]     CT-005    SZERO-2340  rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    E clico em "Open Finance" da duda deslogada
    Então visualizo a FAQ    ${mensagem.open_finance}

CT06 - Validar aproveitar benefícios open finance em novidades bmg
    [Tags]     CT-006    SZERO-2341  rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    E clico em "Open Finance" da duda deslogada
    E clico em "Aproveitar benefícios" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.aproveitar_beneficios}

CT07 - Validar saber mais open finance em novidades bmg
    [Tags]     CT-007    SZERO-2342  rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    E clico em "Open Finance" da duda deslogada
    E clico em "Saber mais" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.saber_mais_open_finance}

CT08 - Validar faq bmg chip em novidades bmg
    [Tags]     CT-008    SZERO-2343  rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    E clico em "Bmg Chip" da duda deslogada
    Então visualizo a FAQ    ${mensagem.bmg_chip}

CT09 - Validar abrir minha conta digital bmg chip em novidades bmg
    [Tags]     CT-009    SZERO-2344  rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    E clico em "Bmg Chip" da duda deslogada
    E clico em "Abrir minha conta digital" da duda deslogada com swipe
    Então sou direcionado para a tela de Identificação

CT10 - Validar conhecer planos pré-pagos bmg chip em novidades bmg
    [Tags]     CT-010    SZERO-2345  rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    E clico em "Bmg Chip" da duda deslogada
    E clico em "Conhecer planos Pré-Pagos" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.conhecer_planos_pre_pagos}

CT11 - Validar faq desconto farmácia em novidades bmg
    [Tags]     CT-011    SZERO-2346  rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    E clico em "Desconto farmácia" da duda deslogada
    Então visualizo a FAQ    ${mensagem.desconto_farmacia}

CT12 - Validar veja o regulamento desconto farmácia em novidades bmg
    [Tags]     CT-012    SZERO-2347  rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    E clico em "Desconto farmácia" da duda deslogada
    E clico em "Veja o regulamento" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.veja_regulamento}

CT13 - Validar faq conhecer cartões bmg desconto farmácia em novidades bmg
    [Tags]     CT-013    SZERO-2348  rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    E clico em "Desconto farmácia" da duda deslogada
    E clico em "Conhecer cartões Bmg" da duda deslogada com swipe
    Então visualizo a FAQ    ${mensagem.conhecer_cartao_bmg}

CT14 - Validar faq cadeira cativa Arena MRV em novidades bmg
    [Tags]     CT-014    SZERO-2349  rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    E clico em "Cadeira Cativa Arena MRV" da duda deslogada
    Então visualizo a FAQ    ${mensagem.cadeira_cativa_arena_mrv}

CT15 - Validar abrir minha conta Galo Bmg cadeira cativa Arena MRV em novidades bmg
    [Tags]     CT-015    SZERO-2350  rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    E clico em "Cadeira Cativa Arena MRV" da duda deslogada
    E clico em "Abrir minha conta Galo Bmg" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.abrir_conta_galo_bmg}

CT16 - Validar tire suas dúvidas cadeira cativa Arena MRV em novidades bmg
    [Tags]     CT-016    SZERO-2351  rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    E clico em "Cadeira Cativa Arena MRV" da duda deslogada
    E clico em "Tire suas dúvidas" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.tire_suas_duvidas_galo_bmg}

CT17 - Validar faq sócio torcedor Galo em novidades bmg
    [Tags]     CT-017    SZERO-2352  rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    E clico em "Sócio Torcedor Galo" da duda deslogada
    Então visualizo a FAQ    ${mensagem.socio_torcedor_galo}

CT18 - Validar abrir minha conta Galo Bmg sócio torcedor Galo em novidades bmg
    [Tags]     CT-018    SZERO-2353  rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    E clico em "Sócio Torcedor Galo" da duda deslogada
    E clico em "Abrir minha conta Galo Bmg" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.abrir_conta_galo_bmg}

CT19 - Validar saber mais sócio torcedor Galo em novidades bmg
    [Tags]     CT-019    SZERO-2354  rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    E clico em "Sócio Torcedor Galo" da duda deslogada
    E clico em "Saber mais" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.saber_mais_galo_bmg}

CT20 - Validar tire suas dúvidas sócio torcedor Galo em novidades bmg
    [Tags]     CT-020    SZERO-2355  rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    E clico em "Sócio Torcedor Galo" da duda deslogada
    E clico em "Tire suas dúvidas" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.tire_suas_duvidas_socio_galo}

CT21 - Validar loja do Galo sócio torcedor Galo em novidades bmg
    [Tags]     CT-021    SZERO-2356  rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    E clico em "Sócio Torcedor Galo" da duda deslogada
    E clico em "Loja do Galo" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.loja_galo}

CT22 - Validar faq fala duda em novidades bmg
    [Tags]     CT-022    SZERO-2357  rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    E clico em "Fala, Duda!" da duda deslogada
    Então visualizo a FAQ    ${mensagem.fala_duda}

CT23 - Validar conhecer o fala duda em novidades bmg
    [Tags]     CT-023    SZERO-2358  rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    E clico em "Fala, Duda!" da duda deslogada
    E clico em "Conhecer o Fala, Duda!" da duda deslogada com swipe
    Então sou redirecionado para o canal do Youtube no canal "Fala, Duda!"

CT24 - Validar faq vozão Bmg em novidades bmg
    [Tags]     CT-024    SZERO-2359  rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Novidades Bmg" da duda deslogada
    E clico em "Vozão Bmg" da duda deslogada
    Então visualizo a FAQ    ${mensagem.vozao_bmg}

