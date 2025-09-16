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
    [Tags]     CT-001    SZERO-2067    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    Então visualizo a FAQ    ${mensagem.produtos_servico}

CT02 - Validar faq poupa pra mim em produtos e serviços
    [Tags]     CT-002    SZERO-2068    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Poupa pra Mim" da duda deslogada
    Então visualizo a FAQ    ${mensagem.poupa_pra_mim}

CT03 - Validar abrir minha conta digital poupa pra mim em produtos e serviços
    [Tags]     CT-003    SZERO-2069    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Poupa pra Mim" da duda deslogada
    E clico em "Abrir minha conta digital" da duda deslogada
    Então sou direcionado para a tela de Identificação

CT04 - Validar saber mais poupa pra mim em produtos e serviços
    [Tags]     CT-004    SZERO-2070    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Poupa pra Mim" da duda deslogada
    E clico em "Saber mais" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.poupa_pra_mim}

CT05 - Validar faq cashback em produtos e serviços
    [Tags]     CT-005    SZERO-2071    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Cashback" da duda deslogada
    Então visualizo a FAQ    ${mensagem.cashback}

CT06 - Validar abrir minha conta digital cashback em produtos e serviços
    [Tags]     CT-006    SZERO-2072    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Cashback" da duda deslogada
    E clico em "Abrir minha conta digital" da duda deslogada
    Então sou direcionado para a tela de Identificação

CT07 - Validar saiba mais cashback em produtos e serviços
    [Tags]     CT-007    SZERO-2073    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Cashback" da duda deslogada
    E clico em "Saiba mais" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.cashback}

CT08 - Validar faq planos de benefícios em produtos e serviços
    [Tags]     CT-008    SZERO-2074    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Plano de Benefícios" da duda deslogada
    Então visualizo a FAQ    ${mensagem.plano_beneficios}

CT09 - Validar saber mais plano de benefícios em produtos e serviços
    [Tags]     CT-009    SZERO-2075    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Plano de Benefícios" da duda deslogada
    E clico em "Saber mais" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.clube_vantagens}

CT10 - Validar abrir minha conta digital planos de benefícios em produtos e serviços
    [Tags]     CT-010    SZERO-2076    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Plano de Benefícios" da duda deslogada
    E clico em "Abrir minha conta digital" da duda deslogada
    Então sou direcionado para a tela de Identificação

CT11 - Validar faq loja virtual bmg em produtos e serviços
    [Tags]     CT-011    SZERO-2077    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Loja virtual Bmg" da duda deslogada
    Então visualizo a FAQ    ${mensagem.faq_loja_virtual_produtos_servicos}

CT12 - Validar abrir minha conta digital loja virtual bmg em produtos e serviços
    [Tags]     CT-012    SZERO-2078    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Loja virtual Bmg" da duda deslogada
    E clico em "Abrir minha conta digital" da duda deslogada
    Então sou direcionado para a tela de Identificação

CT13 - Validar faq investimentos em produtos e serviços
    [Tags]     CT-013    SZERO-2080    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Investimentos" da duda deslogada
    Então visualizo a FAQ    ${mensagem.faq_investimentos_produtos_servicos}

CT14 - Validar saber mais loja virtual bmg em produtos e serviços
    [Tags]     CT-014    SZERO-2079    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Loja virtual Bmg" da duda deslogada
    E clico em "Saber mais" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.clube_vantagens}

CT15 - Validar mais sobre CDB investimentos em produtos e serviços
    [Tags]     CT-015    SZERO-2081    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Investimentos" da duda deslogada
    E clico em "Mais sobre CDB" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.investimentos}

CT16 - Validar faq seguro FGTS protegido bmg em produtos e serviços
    [Tags]     CT-016    SZERO-2092    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Seguros" da duda deslogada
    E clico em "Seguro FGTS Protegido Bmg" da duda deslogada
    Então visualizo a FAQ    ${mensagem.seguro_fgts_protegido}

CT17 - Validar saber mais seguro FGTS protegido bmg em produtos e serviços
    [Tags]     CT-017    SZERO-2093    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Seguros" da duda deslogada
    E clico em "Seguro FGTS Protegido Bmg" da duda Deslogada
    E clico em "Saber mais" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.seguro_fgts}

CT18 - Validar mais sobre LCA investimentos em produtos e serviços
    [Tags]     CT-018    SZERO-2082    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Investimentos" da duda deslogada
    E clico em "Mais sobre LCA" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.mais_sobre_LCA}

CT19 - Validar mais sobre LCI investimentos em produtos e serviços
    [Tags]     CT-019    SZERO-2083    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Investimentos" da duda deslogada
    E clico em "Mais sobre LCI" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.mais_sobre_LCI}

CT20 - Validar mais de CDB Super Poup investimentos em produtos e serviços
    [Tags]     CT-020    SZERO-2084    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Investimentos" da duda deslogada
    E clico em "Mais de CDB Bmg Super Poup" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.mais_de_CDB_super_poup}

CT21 - Validar saber mais bmg empresas em produtos e serviços
    [Tags]     CT-021    SZERO-2095    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Bmg Empresas" da duda deslogada
    E clico em "Saber mais" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.bmg_empresas}

CT22 - Validar faq bmg empresas em produtos e serviços
    [Tags]     CT-022    SZERO-2094    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Bmg Empresas" da duda deslogada
    Então visualizo a FAQ    ${mensagem.bmg_empresas}

CT23 - Validar faq bmg granito em produtos e serviços
    [Tags]     CT-023    SZERO-2097    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Bmg Granito" da duda deslogada
    Então visualizo a FAQ    ${mensagem.bmg_granito}

CT24 - Validar saber mais bmg granito em produtos e serviços
    [Tags]     CT-024    SZERO-2098    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Bmg Granito" da duda deslogada
    E clico em "Saber mais" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.bmg_granito}

CT25 - Validar atendimento via whatsapp bmg granito em produtos e serviços
    [Tags]     CT-025    SZERO-2099    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Bmg Granito" da duda deslogada
    E clico em "Atendimento via WhatsApp" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.whatsapp}

CT26 - Validar faq conta e cartões de time em produtos e serviços
    [Tags]     CT-026    SZERO-2086    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Conta e Cartões de times" da duda deslogada
    Então visualizo a FAQ    ${mensagem.faq_conta_cartoes_de_time}

CT27 - Validar falar com consultor investimentos em produtos e serviços
    [Tags]     CT-027    SZERO-2085    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Investimentos" da duda deslogada
    E clico em "Falar com consultor" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.whatsapp}

CT28 - Validar faq seguros em produtos e serviços
    [Tags]     CT-028    SZERO-2087    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Seguros" da duda deslogada
    Então visualizo a FAQ    ${mensagem.faq_seguros_produtos_servicos}

CT29 - Validar faq seguro prestamista em produtos e serviços
    [Tags]     CT-029    SZERO-2088    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Seguros" da duda deslogada
    E clico em "Seguro Prestamista" da duda deslogada
    Então visualizo a FAQ    ${mensagem.faq_seguro_prestamista}

CT30 - Validar saber mais seguro prestamista em produtos e serviços - Saber mais
    [Tags]     CT-030    SZERO-2089    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Seguros" da duda deslogada
    E clico em "Seguro Prestamista" da duda deslogada
    E clico em "Saber mais" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.url_saber_mais_seguro_prestamista}

CT31 - Validar faq seguro de vida em produtos e serviços
    [Tags]     CT-031    SZERO-2090    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Seguros" da duda deslogada
    E clico em "Seguro de Vida" da duda deslogada
    Então visualizo a FAQ    ${mensagem.faq_seguro_de_vida}

CT32 - Validar app bmg empresas android em produtos e serviços
    [Tags]     CT-032    SZERO-2096    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Bmg Empresas" da duda deslogada
    E clico em "App Bmg Empresas Android" da duda deslogada
    Então sou direcionado para a página da Google Play para instalar o app "Banco bmg: cartão, empréstimo"

CT33 - Validar faq recarga de celular em produtos e serviços
    [Tags]     CT-033    SZERO-2100    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Recarga de celular" da duda deslogada
    Então visualizo a FAQ    ${mensagem.faq_recarga_celular}

CT34 - Validar acessar minha conta recarga de celular em produtos e serviços
    [Tags]     CT-034    SZERO-2101    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Recarga de celular" da duda deslogada
    E clico em "Acessar minha conta" da duda deslogada
    Então sou direcionado para a tela de Identificação

CT35 - Validar faq encontrar banco24horas em produtos e serviços
    [Tags]     CT-035    SZERO-2102    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Encontrar Banco24horas" da duda deslogada
    Então visualizo a FAQ    ${mensagem.faq_encontrar_banco24horas}

CT36 - Validar redirecionamento encontrar banco24horas em produtos e serviços
    [Tags]     CT-036    SZERO-2065    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Encontrar Banco24horas" da duda deslogada
    E clico em "Encontrar Banco 24horas" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.encontrar_banco24horas}

CT37 - Validar faq lojas help em produtos e serviços
    [Tags]     CT-037    SZERO-2064    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Lojas help!" da duda deslogada
    Então visualizo a FAQ    ${mensagem.faq_lojas_help}

CT38 - Validar agenda via por Whatsapp lojas help em produtos e serviços
    [Tags]     CT-038    SZERO-2063    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Lojas help!" da duda deslogada
    E clico em "Agendar visita por WhatsApp" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.whatsapp}

CT39 - Validar encontrar lojas help em produtos e serviços
    [Tags]     CT-039    SZERO-2062    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Lojas help!" da duda deslogada
    E clico em "Encontrar Loja help!" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.encontrar_lojas_help}

CT40 - Validar saber mais lojas help em produtos e serviços
    [Tags]     CT-040    SZERO-2061    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Lojas help!" da duda deslogada
    E clico em "Saber mais" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.saber_mais_lojas_help}

CT41 - Validar saber mais seguro de vida em produtos e serviços
    [Tags]     CT-041    SZERO-2091    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Produtos e Serviços" da duda deslogada
    E clico em "Seguros" da duda deslogada
    E clico em "Seguro de Vida" da duda deslogada
    E clico em "Saber mais" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.seguro_vida}