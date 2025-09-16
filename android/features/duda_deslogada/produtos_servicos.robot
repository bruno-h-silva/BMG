*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${produtos_servico}        ${duda_deslogada.produtos_servico}
${mensagem}                ${duda_deslogada.produtos_servico.mensagem}
${link}                    ${duda_deslogada.produtos_servico.url}

*** Test Cases ***
CT01 - Validar faq em produtos e serviços
    [Tags]     CT-001    SZERO-2020    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    Então visualizo a FAQ    ${mensagem.produtos_servico}

CT02 - Validar faq poupa pra mim em produtos e serviços
    [Tags]     CT-002    SZERO-2021    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Poupa pra Mim" da duda deslogada
    Então visualizo a FAQ    ${mensagem.poupa_pra_mim}

CT03 - Validar abrir minha conta digital poupa pra mim em produtos e serviços
    [Tags]     CT-003    SZERO-2022    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Poupa pra Mim" da duda deslogada
    E clico em "Abrir minha conta digital" da duda deslogada com swipe
    Então sou direcionado para a tela de Identificação

CT04 - Validar saber mais poupa pra mim em produtos e serviços
    [Tags]     CT-004    SZERO-2023    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Poupa pra Mim" da duda deslogada
    E clico em "Saber mais" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.poupa_pra_mim}

CT05 - Validar faq cashback em produtos e serviços
    [Tags]     CT-005    SZERO-2024    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Cashback" da duda deslogada
    Então visualizo a FAQ    ${mensagem.cashback}

CT06 - Validar abrir minha conta digital cashback em produtos e serviços
    [Tags]     CT-006    SZERO-2025    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Cashback" da duda deslogada
    E clico em "Abrir minha conta digital" da duda deslogada
    Então sou direcionado para a tela de Identificação

CT07 - Validar saiba mais cashback em produtos e serviços
    [Tags]     CT-007    SZERO-2026    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Cashback" da duda deslogada
    E clico em "Saiba mais" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.cashback}

CT08 - Validar faq planos de benefícios em produtos e serviços
    [Tags]     CT-008    SZERO-2027    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Plano de Benefícios" da duda deslogada
    Então visualizo a FAQ    ${mensagem.plano_beneficios}

CT09 - Validar saber mais plano de benefícios em produtos e serviços
    [Tags]     CT-009    SZERO-2028    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Plano de Benefícios" da duda deslogada
    E clico em "Saber mais" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.clube_vantagens}

CT10 - Validar abrir minha conta digital planos de benefícios em produtos e serviços
    [Tags]     CT-010    SZERO-2029    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Plano de Benefícios" da duda deslogada
    E clico em "Abrir minha conta digital" da duda deslogada com swipe
    Então sou direcionado para a tela de Identificação

CT11 - Validar faq loja virtual bmg em produtos e serviços
    [Tags]     CT-011    SZERO-2030    leonardo.mesquita
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Loja virtual Bmg" da duda deslogada
    Então visualizo a FAQ    ${mensagem.faq_loja_virtual_produtos_servicos}

CT12 - Validar abrir minha conta digital loja virtual bmg em produtos e serviços
    [Tags]     CT-012    SZERO-2031    leonardo.mesquita
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Loja virtual Bmg" da duda deslogada
    E clico em "Abrir minha conta digital" da duda deslogada
    Então sou direcionado para a tela de Identificação

CT13 - Validar faq investimentos em produtos e serviços
    [Tags]     CT-013    SZERO-2032    leonardo.mesquita
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Investimentos" da duda deslogada
    Então visualizo a FAQ    ${mensagem.faq_investimentos_produtos_servicos}

CT14 - Validar saber mais loja virtual bmg em produtos e serviços
    [Tags]     CT-014    SZERO-2033    leonardo.mesquita
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Loja virtual Bmg" da duda deslogada
    E clico em "Saber mais" da duda deslogada
    Então sou redirecionado para a url    ${link.clube_vantagens}

CT15 - Validar mais sobre CDB investimentos em produtos e serviços
    [Tags]     CT-015    SZERO-2034    leonardo.mesquita
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Investimentos" da duda deslogada
    E clico em "Mais sobre CDB" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.investimentos}

CT16 - Validar faq seguro FGTS protegido bmg em produtos e serviços
    [Tags]     CT-016    SZERO-2045    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Seguros" da duda deslogada
    E clico em "Seguro FGTS Protegido Bmg" da duda deslogada
    Então visualizo a FAQ    ${mensagem.seguro_fgts_protegido}

CT17 - Validar saber mais seguro FGTS protegido bmg em produtos e serviços
    [Tags]     CT-017    SZERO-2046    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Seguros" da duda deslogada
    E clico em "Seguro FGTS Protegido Bmg" da duda Deslogada
    E clico em "Saber mais" da duda deslogada
    Então sou redirecionado para a url    ${link.seguro_fgts}

CT18 - Validar mais sobre LCA investimentos em produtos e serviços
    [Tags]     CT-018    SZERO-2035    leonardo.mesquita
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Investimentos" da duda deslogada
    E clico em "Mais sobre LCA" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.mais_sobre_LCA}

CT19 - Validar mais sobre LCI investimentos em produtos e serviços
    [Tags]     CT-019    SZERO-2036    leonardo.mesquita
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Investimentos" da duda deslogada
    E clico em "Mais sobre LCI" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.mais_sobre_LCI}

CT20 - Validar mais de CDB Super Poup investimentos em produtos e serviços
    [Tags]     CT-020    SZERO-2037    leonardo.mesquita
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Investimentos" da duda deslogada
    E clico em "Mais de CDB Bmg Super Poup" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.mais_de_CDB_super_poup}

CT21 - Validar saber mais bmg empresas em produtos e serviços
    [Tags]     CT-021    SZERO-2047    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Bmg Empresas" da duda deslogada
    E clico em "Saber mais" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.bmg_empresas}

CT22 - Validar faq bmg empresas em produtos e serviços
    [Tags]     CT-022    SZERO-2048    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Bmg Empresas" da duda deslogada
    Então visualizo a FAQ    ${mensagem.bmg_empresas}

CT23 - Validar faq bmg granito em produtos e serviços
    [Tags]     CT-023    SZERO-2050    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Bmg Granito" da duda deslogada
    Então visualizo a FAQ    ${mensagem.bmg_granito}

CT24 - Validar saber mais bmg granito em produtos e serviços
    [Tags]     CT-024    SZERO-2051    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Bmg Granito" da duda deslogada
    E clico em "Saber mais" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.bmg_granito}

CT25 - Validar atendimento via whatsapp bmg granito em produtos e serviços
    [Tags]     CT-025    SZERO-2052    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Bmg Granito" da duda deslogada
    E clico em "Atendimento via WhatsApp" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.whatsapp}

CT26 - Validar faq conta e cartões de time em produtos e serviços
    [Tags]     CT-026    SZERO-2038    leonardo.mesquita
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Conta e Cartões de times" da duda deslogada
    Então visualizo a FAQ    ${mensagem.faq_conta_cartoes_de_time}

CT27 - Validar falar com consultor investimentos em produtos e serviços
    [Tags]     CT-027    SZERO-2039    leonardo.mesquita
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Investimentos" da duda deslogada
    E clico em "Falar com consultor" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.whatsapp}

CT28 - Validar faq seguros em produtos e serviços
    [Tags]     CT-028    SZERO-2040    leonardo.mesquita
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Seguros" da duda deslogada
    Então visualizo a FAQ    ${mensagem.faq_seguros_produtos_servicos}

CT29 - Validar faq seguro prestamista em produtos e serviços
    [Tags]     CT-029    SZERO-2041    leonardo.mesquita
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Seguros" da duda deslogada
    E clico em "Seguro Prestamista" da duda deslogada
    Então visualizo a FAQ    ${mensagem.faq_seguro_prestamista}

CT30 - Validar saber mais seguro prestamista em produtos e serviços
    [Tags]     CT-030    SZERO-2042    leonardo.mesquita
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Seguros" da duda deslogada
    E clico em "Seguro Prestamista" da duda deslogada
    E clico em "Saber mais" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.url_saber_mais_seguro_prestamista}

CT31 - Validar faq seguro de vida em produtos e serviços
    [Tags]     CT-031    SZERO-2043    leonardo.mesquita
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Seguros" da duda deslogada
    E clico em "Seguro de Vida" da duda deslogada
    Então visualizo a FAQ    ${mensagem.faq_seguro_de_vida}

CT32 - Validar app bmg empresas android em produtos e serviços
    [Tags]     CT-032    SZERO-2049    rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Bmg Empresas" da duda deslogada
    E clico em "App Bmg Empresas Android" da duda deslogada
    Então sou direcionado para a página da Google Play para instalar o app "Banco bmg: cartão, empréstimo"

CT33 - Validar faq recarga de celular em produtos e serviços
    [Tags]     CT-033    SZERO-2053    rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Recarga de celular" da duda deslogada
    Então visualizo a FAQ    ${mensagem.faq_recarga_celular}

CT34 - Validar acessar minha conta recarga de celular em produtos e serviços
    [Tags]     CT-034    SZERO-2054    rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Recarga de celular" da duda deslogada
    E clico em "Acessar minha conta" da duda deslogada
    Então sou direcionado para a tela de Identificação

CT35 - Validar faq encontrar banco24horas em produtos e serviços
    [Tags]     CT-035    SZERO-2055    rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Encontrar Banco24horas" da duda deslogada com swipe
    Então visualizo a FAQ    ${mensagem.faq_encontrar_banco24horas}

CT36 - Validar redirecionamento encontrar banco24horas em produtos e serviços
    [Tags]     CT-036    SZERO-2056    rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Encontrar Banco24horas" da duda deslogada com swipe
    E clico em "Encontrar Banco 24horas" da duda deslogada
    Então sou redirecionado para a url    ${link.encontrar_banco24horas}

CT37 - Validar faq lojas help em produtos e serviços
    [Tags]     CT-037    SZERO-2057    rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Lojas help!" da duda deslogada com swipe
    Então visualizo a FAQ    ${mensagem.faq_lojas_help}

CT38 - Validar agenda via por Whatsapp lojas help em produtos e serviços
    [Tags]     CT-038    SZERO-2058    rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Lojas help!" da duda deslogada com swipe
    E clico em "Agendar visita por WhatsApp" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.agenda_via_whatsapp}

CT39 - Validar encontrar lojas help em produtos e serviços
    [Tags]     CT-039    SZERO-2059    rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Lojas help!" da duda deslogada com swipe
    E clico em "Encontrar Loja help!" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.encontrar_lojas_help}

CT40 - Validar saber mais lojas help em produtos e serviços
    [Tags]     CT-040    SZERO-2060    rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Lojas help!" da duda deslogada com swipe
    E clico em "Saber mais" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.saber_mais_lojas_help}

CT41 - Validar saber mais seguro de vida em produtos e serviços
    [Tags]     CT-041    SZERO-2044    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Seguros" da duda deslogada
    E clico em "Seguro de Vida" da duda deslogada
    E clico em "Saber mais" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.seguro_vida}