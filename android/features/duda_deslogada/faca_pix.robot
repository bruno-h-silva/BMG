*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${faca_pix}        ${duda_deslogada.faca_pix}
${mensagem}        ${duda_deslogada.faca_pix.mensagem}
${link}            ${duda_deslogada.faca_pix.url}

*** Test Cases ***
CT01 - Validar faq em faça um PIX
    [Tags]     CT-001    SZERO-2123   rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    Então visualizo a FAQ    ${mensagem.faca_um_pix}

CT02 - Validar faq o que é o Pix em faça um PIX
    [Tags]     CT-002    SZERO-2124    rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Pix" da duda deslogada
    E clico em "O que é o Pix" da duda deslogada
    Então visualizo a FAQ    ${mensagem.o_que_e_pix}

CT03 - Validar faq informações sobre Pix em faça um PIX
    [Tags]     CT-003    SZERO-2125   rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Pix" da duda deslogada
    Então visualizo a FAQ    ${mensagem.informacoes_sobre_pix}

CT04 - Validar fazer um Pix o que é o Pix em faça um PIX
    [Tags]     CT-004    SZERO-2126   rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Pix" da duda deslogada
    E clico em "O que é o Pix" da duda deslogada
    E clico em "Fazer um Pix" da duda deslogada com swipe
    Então sou redirecionado para tela de Informe seu e CPF

CT05 - Validar saber mais sobre o Pix o que é o Pix em faça um PIX
    [Tags]     CT-005    SZERO-2127   rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Pix" da duda deslogada
    E clico em "O que é o Pix" da duda deslogada
    E clico em "Saber mais sobre o Pix" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.saber_mais_sobre_pix}

CT06 - Validar tire suas dúvidas o que é o Pix em faça um PIX
    [Tags]     CT-006    SZERO-2128   rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Pix" da duda deslogada
    E clico em "O que é o Pix" da duda deslogada
    E clico em "Tire suas dúvidas" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.tire_suas_duvidas}

CT07 - Validar faq como fazer um Pix em faça um PIX
    [Tags]     CT-007    SZERO-2129    rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Pix" da duda deslogada
    E clico em "Como fazer um Pix" da duda deslogada
    Então visualizo a FAQ    ${mensagem.como_fazer_pix}

CT08 - Validar saber mais sobre o Pix como fazer um Pix em faça um PIX
    [Tags]     CT-008    SZERO-2130   rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Pix" da duda deslogada
    E clico em "Como fazer um Pix" da duda deslogada
    E clico em "Saber mais sobre o Pix" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.saber_mais_sobre_pix}

CT09 - Validar fazer um Pix como fazer um Pix em faça um PIX
    [Tags]     CT-009    SZERO-2131   rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Pix" da duda deslogada
    E clico em "Como fazer um Pix" da duda deslogada
    E clico em "Fazer um Pix" da duda deslogada com swipe
    Então sou redirecionado para tela de Informe seu e CPF

CT10 - Validar tire suas dúvidas como fazer um Pix em faça um PIX
    [Tags]     CT-010    SZERO-2132   rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Pix" da duda deslogada
    E clico em "Como fazer um Pix" da duda deslogada
    E clico em "Tire suas dúvidas" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.tire_suas_duvidas}

CT11 - Validar faq qual limite do Pix em faça um PIX
    [Tags]     CT-011    SZERO-2133    rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Pix" da duda deslogada
    E clico em "Qual limite do Pix" da duda deslogada
    Então visualizo a FAQ    ${mensagem.qual_limite_pix}

CT12 - Validar fazer um Pix qual limite do Pix em faça um PIX
    [Tags]     CT-012    SZERO-2134   rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Pix" da duda deslogada
    E clico em "Qual limite do Pix" da duda deslogada
    E clico em "Fazer um Pix" da duda deslogada com swipe
    Então sou redirecionado para tela de Informe seu e CPF

CT13 - Validar tire suas dúvidas qual limite do Pix em faça um PIX
    [Tags]     CT-013    SZERO-2135   rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Pix" da duda deslogada
    E clico em "Qual limite do Pix" da duda deslogada
    E clico em "Tire suas dúvidas" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.tire_suas_duvidas}

CT14 - Validar saber mais sobre o Pix qual limite do Pix em faça um PIX
    [Tags]     CT-014    SZERO-2136   rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Pix" da duda deslogada
    E clico em "Qual limite do Pix" da duda deslogada
    E clico em "Saber mais sobre o Pix" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.saber_mais_sobre_pix}

CT15 - Validar saber mais informações sobre Pix em faça um PIX
    [Tags]     CT-015    SZERO-2137   rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Pix" da duda deslogada
    E clico em "Saber mais" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.saber_mais}

CT16 - Validar tire suas dúvidas informações sobre Pix em faça um PIX
    [Tags]     CT-016    SZERO-2138   rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Pix" da duda deslogada
    E clico em "Tire suas dúvidas" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.tire_suas_duvidas}

CT17 - Validar faq informações sobre chave Pix em faça um PIX
    [Tags]     CT-017    SZERO-2139    rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Chave Pix" da duda deslogada
    Então visualizo a FAQ    ${mensagem.informacoes_sobre_chave_pix}

CT18 - Validar faq o que é chave Pix em faça um PIX
    [Tags]     CT-018    SZERO-2140   rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Chave Pix" da duda deslogada
    E clico em "O que é chave Pix" da duda deslogada
    Então visualizo a FAQ    ${mensagem.o_que_e_chave_pix}

CT19 - Validar cadastrar chave Pix o que é chave Pix em faça um PIX
    [Tags]     CT-019    SZERO-2141   rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Chave Pix" da duda deslogada
    E clico em "O que é chave Pix" da duda deslogada
    E clico em "Cadastrar chave Pix" da duda deslogada
    Então sou redirecionado para tela de Informe seu e CPF

CT20 - Validar tire suas dúvidas portabilidade da chave Pix em faça um PIX
    [Tags]     CT-020    SZERO-2150   rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Chave Pix" da duda deslogada
    E clico em "Portabilidade da chave Pix" da duda deslogada
    E clico em "Tire suas dúvidas" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.tire_suas_duvidas}

CT21 - Validar saber mais portabilidade da chave Pix em faça um PIX
    [Tags]     CT-021    SZERO-2151   rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Chave Pix" da duda deslogada
    E clico em "Portabilidade da chave Pix" da duda deslogada
    E clico em "Saber mais" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.saber_mais}

CT22 - Validar saber mais informações sobre chave Pix em faça um PIX
    [Tags]     CT-022    SZERO-2152   rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Chave Pix" da duda deslogada
    E clico em "Saber mais" da duda deslogada
    Então sou redirecionado para a url    ${link.saber_mais}

CT23 - Validar tire suas dúvidas informações sobre chave Pix em faça um PIX
    [Tags]     CT-023    SZERO-2153   rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Chave Pix" da duda deslogada
    E clico em "Tire suas dúvidas" da duda deslogada
    Então sou redirecionado para a url    ${link.tire_suas_duvidas}

CT24 - Validar faq problemas com o Pix em faça um PIX
    [Tags]     CT-024    SZERO-2154   rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Problemas com o Pix" da duda deslogada
    Então visualizo a FAQ    ${mensagem.problemas_com_o_pix}

CT25 - Validar saber mais pix não caiu em faça um PIX
    [Tags]     CT-025    SZERO-2157   rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Problemas com o Pix" da duda deslogada
    E clico em "Pix não caiu" da duda deslogada
    E clico em "Saber mais" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.saber_mais}

CT26 - Validar tire suas dúvidas pix não caiu em faça um PIX
    [Tags]     CT-026    SZERO-2158   rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Problemas com o Pix" da duda deslogada
    E clico em "Pix não caiu" da duda deslogada
    E clico em "Tire suas dúvidas" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.tire_suas_duvidas}

CT27 - Validar faq pix não caiu em faça um PIX
    [Tags]     CT-027    SZERO-2155   rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Problemas com o Pix" da duda deslogada
    E clico em "Pix não caiu" da duda deslogada
    Então visualizo a FAQ    ${mensagem.pix_nao_caiu}

CT28 - Validar falar com Bmg pix não caiu em faça um PIX
    [Tags]     CT-028    SZERO-2156   rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Problemas com o Pix" da duda deslogada
    E clico em "Pix não caiu" da duda deslogada
    E clico em "Falar com Bmg" da duda deslogada
    Então visualizo a FAQ    ${mensagem.falar_com_bmg}

CT29 - Validar falar com Bmg problemas com o Pix em faça um PIX
    [Tags]     CT-029    SZERO-2159   rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Problemas com o Pix" da duda deslogada
    E clico em "Falar com Bmg" da duda deslogada
    Então visualizo a FAQ    ${mensagem.falar_com_bmg}

CT30 - Validar saber mais falar com Bmg em faça um PIX
    [Tags]     CT-030    SZERO-2160   rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Problemas com o Pix" da duda deslogada
    E clico em "Falar com Bmg" da duda deslogada
    E clico em "Saber mais" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.saber_mais}

CT31 - Validar tire suas dúvidas falar com Bmg em faça um PIX
    [Tags]     CT-031    SZERO-2161   rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Problemas com o Pix" da duda deslogada
    E clico em "Falar com Bmg" da duda deslogada
    E clico em "Tire suas dúvidas" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.tire_suas_duvidas}

CT32 - Validar faq reclamações em faça um PIX
    [Tags]     CT-032    SZERO-2162   rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Problemas com o Pix" da duda deslogada
    E clico em "Falar com Bmg" da duda deslogada
    E clico em "Reclamações" da duda deslogada com swipe
    Então visualizo a FAQ    ${mensagem.reclamacoes}

CT33 - Validar site Banco Central reclamações em faça um PIX
    [Tags]     CT-033    SZERO-2163   rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Problemas com o Pix" da duda deslogada
    E clico em "Falar com Bmg" da duda deslogada
    E clico em "Reclamações" da duda deslogada com swipe
    E clico em "Site Banco Central" da duda deslogada
    Então sou redirecionado para a url    ${link.site_banco_central}

CT34 - Validar saber mais problemas com o Pix em faça um PIX
    [Tags]     CT-034    SZERO-2164   rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Problemas com o Pix" da duda deslogada
    E clico em "Falar com Bmg" da duda deslogada
    E clico em "Saber mais" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.saber_mais}

CT35 - Validar tire suas dúvidas problemas com o Pix em faça um PIX
    [Tags]     CT-035    SZERO-2165   rafael_marques
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Problemas com o Pix" da duda deslogada
    E clico em "Falar com Bmg" da duda deslogada
    E clico em "Tire suas dúvidas" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.tire_suas_duvidas}

CT36 - Validar saber mais cadastrar ou excluir chave Pix em faça um PIX
    [Tags]     CT-036    SZERO-2146   vinicius_alves
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Chave Pix" da duda deslogada
    E clico em "Cadastrar ou excluir chave Pix" da duda deslogada
    E clico em "Saber mais" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.saber_mais}

CT37 - Validar tire suas dúvidas cadastrar ou excluir chave Pix em faça um PIX
    [Tags]     CT-037    SZERO-2147   vinicius_alves
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Chave Pix" da duda deslogada
    E clico em "Cadastrar ou excluir chave Pix" da duda deslogada
    E clico em "Tire suas dúvidas" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.tire_suas_duvidas}

CT38 - Validar faq portabilidade da chave Pix em faça um PIX
    [Tags]     CT-038    SZERO-2148   vinicius_alves
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Chave Pix" da duda deslogada
    E clico em "Portabilidade da chave Pix" da duda deslogada
    Então visualizo a FAQ        ${mensagem.faq_fazer_portabilidade}

CT39 - Validar fazer portabilidade pix portabilidade da chave Pix em faça um PIX
    [Tags]     CT-039    SZERO-2149   vinicius_alves
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Chave Pix" da duda deslogada
    E clico em "Portabilidade da chave Pix" da duda deslogada
    E clico em "Fazer portabilidade Pix" da duda deslogada com swipe
    Então sou direcionado para a tela de Identificação

CT40 - Validar tire suas dúvidas o que é chave Pix em faça um PIX
    [Tags]     CT-040    SZERO-2142   thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Chave Pix" da duda deslogada
    E clico em "O que é chave Pix" da duda deslogada
    E clico em "Tire suas dúvidas" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.tire_suas_duvidas}

CT41 - Validar saber mais o que é chave Pix em faça um PIX
    [Tags]     CT-041    SZERO-2143   thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Chave Pix" da duda deslogada
    E clico em "O que é chave Pix" da duda deslogada
    E clico em "Saber mais" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.saber_mais}

CT42 - Validar redirecionamento cadastrar ou excluir chave Pix em faça um PIX
    [Tags]     CT-042    SZERO-2144   thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Chave Pix" da duda deslogada
    E clico em "Cadastrar ou excluir chave Pix" da duda deslogada
    E clico em "Cadastrar ou excluir chave Pix" novamente
    Então sou direcionado para a tela de Identificação

CT43 - Validar faq cadastrar ou excluir chave Pix em faça um PIX
    [Tags]     CT-043    SZERO-2145   thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Chave Pix" da duda deslogada
    E clico em "Cadastrar ou excluir chave Pix" da duda deslogada
    Então visualizo a FAQ        ${mensagem.cadastrar_chave}


