*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${faca_pix}        ${duda_deslogada.faca_pix}
${mensagem}        ${duda_deslogada.faca_pix.mensagem}
${link}            ${duda_deslogada.faca_pix.url}

*** Test Cases ***
CT01 - Validar faq faça um PIX
    [Tags]     CT-001    SZERO-2166   vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    Então visualizo a FAQ    ${mensagem.faca_um_pix}

CT02 - Validar faq o que é Pix em faça um PIX
    [Tags]     CT-002    SZERO-2168    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Pix" da duda deslogada
    E clico em "O que é o Pix" da duda deslogada
    Então visualizo a FAQ    ${mensagem.o_que_e_pix}

CT03 - Validar faq informações sobre Pix em faça um PIX
    [Tags]     CT-003    SZERO-2167   vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Pix" da duda deslogada
    Então visualizo a FAQ    ${mensagem.informacoes_sobre_pix}

CT04 - Validar fazer um Pix o que é o Pix em faça um PIX
    [Tags]     CT-004    SZERO-2169   vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Pix" da duda deslogada
    E clico em "O que é o Pix" da duda deslogada
    E clico em "Fazer um Pix" da duda deslogada
    Então sou redirecionado para tela de Informe seu e CPF

CT05 - Validar saber mais sobre o Pix o que é o Pix em faça um PIX
    [Tags]     CT-005    SZERO-2170   vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Pix" da duda deslogada
    E clico em "O que é o Pix" da duda deslogada
    E clico em "Saber mais sobre o Pix" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.saber_mais_sobre_pix}

CT06 - Validar tire suas dúvidas o que é o Pix em faça um PIX
    [Tags]     CT-006    SZERO-2171   vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Pix" da duda deslogada
    E clico em "O que é o Pix" da duda deslogada
    E clico em "Tire suas dúvidas" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.tire_suas_duvidas}

CT07 - Validar faq como fazer um Pix em faça um PIX
    [Tags]     CT-007    SZERO-2172    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Pix" da duda deslogada
    E clico em "Como fazer um Pix" da duda deslogada
    Então visualizo a FAQ    ${mensagem.como_fazer_pix}

CT08 - Validar saber mais sobre o Pix como fazer um Pix em faça um PIX
    [Tags]     CT-008    SZERO-2174   vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Pix" da duda deslogada
    E clico em "Como fazer um Pix" da duda deslogada
    E clico em "Saber mais sobre o Pix" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.saber_mais_sobre_pix}

CT09 - Validar fazer um Pix como fazer um Pix em faça um PIX
    [Tags]     CT-009    SZERO-2173   vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Pix" da duda deslogada
    E clico em "Como fazer um Pix" da duda deslogada
    E clico em "Fazer um Pix" da duda deslogada
    Então sou redirecionado para tela de Informe seu e CPF

CT10 - Validar tire suas dúvidas como fazer um Pix em faça um PIX
    [Tags]     CT-010    SZERO-2175   vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Pix" da duda deslogada
    E clico em "Como fazer um Pix" da duda deslogada
    E clico em "Tire suas dúvidas" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.tire_suas_duvidas}

CT11 - Validar faq qual limite do Pix em faça um PIX
    [Tags]     CT-011    SZERO-2176    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Pix" da duda deslogada
    E clico em "Qual limite do Pix" da duda deslogada
    Então visualizo a FAQ    ${mensagem.qual_limite_pix}

CT12 - Validar fazer um Pix qual limite do Pix em faça um PIX
    [Tags]     CT-012    SZERO-2177   vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Pix" da duda deslogada
    E clico em "Qual limite do Pix" da duda deslogada
    E clico em "Fazer um Pix" da duda deslogada
    Então sou redirecionado para tela de Informe seu e CPF

CT13 - Validar tire suas dúvidas qual limite do Pix em faça um PIX
    [Tags]     CT-013    SZERO-2179   vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Pix" da duda deslogada
    E clico em "Qual limite do Pix" da duda deslogada
    E clico em "Tire suas dúvidas" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.tire_suas_duvidas}

CT14 - Validar saber mais sobre o Pix qual limite do Pix em faça um PIX
    [Tags]     CT-014    SZERO-2178   vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Pix" da duda deslogada
    E clico em "Qual limite do Pix" da duda deslogada
    E clico em "Saber mais sobre o Pix" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.saber_mais_sobre_pix}

CT15 - Validar saber mais informações sobre Pix em faça um PIX
    [Tags]     CT-015    SZERO-2180   vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Pix" da duda deslogada
    E clico em "Saber mais" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.saber_mais}

CT16 - Validar tire suas dúvidas informações sobre Pix em faça um PIX
    [Tags]     CT-016    SZERO-2181   vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Pix" da duda deslogada
    E clico em "Tire suas dúvidas" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.tire_suas_duvidas}

CT17 - Validar faq informações sobre chave Pix em faça um PIX
    [Tags]     CT-017    SZERO-2182    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Chave Pix" da duda deslogada
    Então visualizo a FAQ    ${mensagem.informacoes_sobre_chave_pix}

CT18 - Validar faq o que é chave Pix em faça um PIX
    [Tags]     CT-018    SZERO-2183   vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Chave Pix" da duda deslogada
    E clico em "O que é chave Pix" da duda deslogada
    Então visualizo a FAQ    ${mensagem.o_que_e_chave_pix}

CT19 - Validar cadastrar chave Pix o que é chave Pix em faça um PIX
    [Tags]     CT-019    SZERO-2184   vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Chave Pix" da duda deslogada
    E clico em "O que é chave Pix" da duda deslogada
    E clico em "Cadastrar chave Pix" da duda deslogada
    Então sou redirecionado para tela de Informe seu e CPF

CT20 - Validar tire suas dúvidas portabilidade da chave Pix em faça um PIX
    [Tags]     CT-020    SZERO-2194   vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Chave Pix" da duda deslogada
    E clico em "Portabilidade da chave Pix" da duda deslogada
    E clico em "Tire suas dúvidas" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.tire_suas_duvidas}

CT21 - Validar saber mais portabilidade da chave Pix em faça um PIX
    [Tags]     CT-021    SZERO-2193   vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Chave Pix" da duda deslogada
    E clico em "Portabilidade da chave Pix" da duda deslogada
    E clico em "Saber mais" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.saber_mais}

CT22 - Validar saber mais informações sobre chave Pix em faça um PIX
    [Tags]     CT-022    SZERO-2195   vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Chave Pix" da duda deslogada
    E clico em "Saber mais" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.saber_mais}

CT23 - Validar tire suas dúvidas informações sobre chave Pix em faça um PIX
    [Tags]     CT-023    SZERO-2196   vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Chave Pix" da duda deslogada
    E clico em "Tire suas dúvidas" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.tire_suas_duvidas}

CT24 - Validar faq problemas com o Pix em faça um PIX
    [Tags]     CT-024    SZERO-2197   vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Problemas com o Pix" da duda deslogada
    Então visualizo a FAQ    ${mensagem.problemas_com_o_pix}

CT25 - Validar saiba mais pix não caiu em faça um PIX
    [Tags]     CT-025    SZERO-2200   vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Problemas com o Pix" da duda deslogada
    E clico em "Pix não caiu" da duda deslogada
    E clico em "Saber mais" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.saber_mais}

CT26 - Validar tire suas dúvidas pix não caiu em faça um PIX
    [Tags]     CT-026    SZERO-2201   vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Problemas com o Pix" da duda deslogada
    E clico em "Pix não caiu" da duda deslogada
    E clico em "Tire suas dúvidas" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.tire_suas_duvidas}

CT27 - Validar faq pix não caiu em faça um PIX
    [Tags]     CT-027    SZERO-2198   vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Problemas com o Pix" da duda deslogada
    E clico em "Pix não caiu" da duda deslogada
    Então visualizo a FAQ    ${mensagem.pix_nao_caiu}

CT28 - Validar falar com Bmg pix não caiu em faça um PIX
    [Tags]     CT-028    SZERO-2199   vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Problemas com o Pix" da duda deslogada
    E clico em "Pix não caiu" da duda deslogada
    E clico em "Falar com Bmg" da duda deslogada
    Então visualizo a FAQ    ${mensagem.falar_com_bmg}

CT29 - Validar falar com Bmg problemas com o Pix em faça um PIX
    [Tags]     CT-029    SZERO-2202   vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Problemas com o Pix" da duda deslogada
    E clico em "Falar com Bmg" da duda deslogada
    Então visualizo a FAQ    ${mensagem.falar_com_bmg}

CT30 - Validar saber mais falar com Bmg em faça um PIX
    [Tags]     CT-030    SZERO-2203   vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Problemas com o Pix" da duda deslogada
    E clico em "Falar com Bmg" da duda deslogada
    E clico em "Saber mais" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.saber_mais}

CT31 - Validar tire suas dúvidas falar com Bmg em faça um PIX
    [Tags]     CT-031    SZERO-2204   vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Problemas com o Pix" da duda deslogada
    E clico em "Falar com Bmg" da duda deslogada
    E clico em "Tire suas dúvidas" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.tire_suas_duvidas}

CT32 - Validar faq reclamações em faça um PIX
    [Tags]     CT-032    SZERO-2205   vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Problemas com o Pix" da duda deslogada
    E clico em "Falar com Bmg" da duda deslogada
    E clico em "Reclamações" da duda deslogada
    Então visualizo a FAQ    ${mensagem.reclamacoes}

CT33 - Validar site Banco Central reclamações em faça um PIX
    [Tags]     CT-033    SZERO-2206   vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Problemas com o Pix" da duda deslogada
    E clico em "Falar com Bmg" da duda deslogada
    E clico em "Reclamações" da duda deslogada
    E clico em "Site Banco Central" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.site_banco_central}

CT34 - Validar saber mais problemas com o Pix em faça um PIX
    [Tags]     CT-034    SZERO-2207   vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Problemas com o Pix" da duda deslogada
    E clico em "Falar com Bmg" da duda deslogada
    E clico em "Saber mais" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.saber_mais}

CT35 - Validar tire suas dúvidas problemas com o Pix em faça um PIX
    [Tags]     CT-035    SZERO-2208   vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Problemas com o Pix" da duda deslogada
    E clico em "Falar com Bmg" da duda deslogada
    E clico em "Tire suas dúvidas" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.tire_suas_duvidas}

CT36 - Validar saber mais cadastrar ou excluir chave Pix em faça um PIX
    [Tags]     CT-036    SZERO-2189   vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Chave Pix" da duda deslogada
    E clico em "Cadastrar ou excluir chave Pix" da duda deslogada
    E clico em "Saber mais" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.saber_mais}

CT37 - Validar tire suas dúvidas cadastrar ou excluir chave Pix em faça um PIX
    [Tags]     CT-037    SZERO-2190   vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Chave Pix" da duda deslogada
    E clico em "Cadastrar ou excluir chave Pix" da duda deslogada
    E clico em "Tire suas dúvidas" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.tire_suas_duvidas}

CT38 - Validar faq portabilidade da chave Pix em faça um PIX
    [Tags]     CT-038    SZERO-2191   vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Chave Pix" da duda deslogada
    E clico em "Portabilidade da chave Pix" da duda deslogada
    Então visualizo a FAQ        ${mensagem.faq_fazer_portabilidade}

CT39 - Validar fazer portabilidade pix portabilidade da chave Pix em faça um PIX
    [Tags]     CT-039    SZERO-2192   vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Chave Pix" da duda deslogada
    E clico em "Portabilidade da chave Pix" da duda deslogada
    E clico em "Fazer portabilidade Pix" da duda deslogada
    Então sou direcionado para a tela de Identificação

CT40 - Validar tire suas dúvidas o que é chave Pix em faça um PIX
    [Tags]     CT-040    SZERO-2185   vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Chave Pix" da duda deslogada
    E clico em "O que é chave Pix" da duda deslogada
    E clico em "Tire suas dúvidas" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.tire_suas_duvidas}

CT41 - Validar saber mais o que é chave Pix em faça um PIX
    [Tags]     CT-041    SZERO-2186   vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Chave Pix" da duda deslogada
    E clico em "O que é chave Pix" da duda deslogada
    E clico em "Saber mais" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.saber_mais}

CT42 - Validar redirecionamento cadastrar ou excluir chave Pix em faça um PIX
    [Tags]     CT-042    SZERO-2188   vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Chave Pix" da duda deslogada
    E clico em "Cadastrar ou excluir chave Pix" da duda deslogada
    E clico em "Cadastrar ou excluir chave Pix" da duda deslogada novamente
    Então sou direcionado para a tela de Identificação

CT43 - Validar faq cadastrar ou excluir chave Pix em faça um PIX
    [Tags]     CT-043    SZERO-2187   vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Faça um Pix" da duda deslogada
    E clico em "Informações sobre Chave Pix" da duda deslogada
    E clico em "Cadastrar ou excluir chave Pix" da duda deslogada
    Então visualizo a FAQ        ${mensagem.cadastrar_chave}