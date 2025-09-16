*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${emprestimos}        ${duda_deslogada.emprestimos}
${mensagem}           ${duda_deslogada.emprestimos.mensagem}
${link}               ${duda_deslogada.emprestimos.url}

*** Test Cases ***
CT01 - Validar redirecionamento pedir cartão benefício em empréstimos
    [Tags]     CT-001    SZERO-1913    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Empréstimos" da duda deslogada
    E clico em "Cartão Consignado Benefício" da duda deslogada
    E clico em "Pedir Cartão Benefício" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.whatsapp}

CT02 - Validar perguntas frequentes cartão consignado benefício em empréstimos
    [Tags]     CT-002    SZERO-1914    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Empréstimos" da duda deslogada
    E clico em "Cartão Consignado Benefício" da duda deslogada
    E clico em "Perguntas frequentes" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.credito_consignado}

CT03 - Validar faq Empréstimo com garantia em empréstimos
    [Tags]     CT-003    SZERO-1915    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Empréstimos" da duda deslogada
    E clico em "Empréstimo com garantia" da duda deslogada
    Então visualizo a FAQ    ${mensagem.emprestimos_com_garantia}

CT04 - Validar redirecionamento simular empréstimo em empréstimos
    [Tags]     CT-004    SZERO-1916    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Empréstimos" da duda deslogada
    E clico em "Empréstimo com garantia" da duda deslogada
    E clico em "Simular empréstimo" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.selecione_garantia}

CT05 - Validar perguntas frequentes Empréstimo com garantia em empréstimos
    [Tags]     CT-005    SZERO-1917    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Empréstimos" da duda deslogada
    E clico em "Empréstimo com garantia" da duda deslogada
    E clico em "Perguntas frequentes" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.emprestimo_garantia}

CT06 - Validar faq empréstimos
    [Tags]     CT-006    SZERO-1908    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Empréstimos" da duda deslogada
    Então visualizo a FAQ		${mensagem.faq_emprestimos}

CT07 - Validar faq cartão consignado em empréstimos
    [Tags]     CT-007    SZERO-1909    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Empréstimos" da duda deslogada
    E clico em "Cartão Consignado" da duda deslogada
    Então visualizo a FAQ		${mensagem.faq_cartao_consignado}

CT08 - Validar perguntas frequentes cartão consignado em empréstimos
    [Tags]     CT-008    SZERO-1911    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Empréstimos" da duda deslogada
    E clico em "Cartão Consignado" da duda deslogada
    E clico em "Perguntas frequentes" da duda deslogada
    Então a Duda me redireciona para a URL			${link.perguntas_frequentes_consignado}

CT09 - Validar encontrar uma loja help empréstimo dinheiro extra em empréstimos
    [Tags]     CT-009    SZERO-1922    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Empréstimos" da duda deslogada
    E clico em "Empréstimo Dinheiro Extra" da duda deslogada
    E clico em "Encontrar uma Loja help!" da duda deslogada
    Então a Duda me redireciona para a URL			${link.loja_help}

CT10 - Validar perguntas frequentes empréstimo dinheiro extra em empréstimos
    [Tags]     CT-010    SZERO-1923    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Empréstimos" da duda deslogada
    E clico em "Empréstimo Dinheiro Extra" da duda deslogada
    E clico em "Perguntas frequentes" da duda deslogada
    Então a Duda me redireciona para a URL			${link.perguntas_frequentes_pessoal}

CT11 - Validar faq empréstimo consignado em empréstimos
    [Tags]     CT-011    SZERO-1918    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Empréstimos" da duda deslogada
    E clico em "Empréstimo Consignado" da duda deslogada
    Então visualizo a FAQ    ${mensagem.emprestimo_consignado}

CT12 - Validar redirecionamento pedir empréstimo consignado em empréstimos
    [Tags]     CT-012    SZERO-1919    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Empréstimos" da duda deslogada
    E clico em "Empréstimo Consignado" da duda deslogada
    E clico em "Pedir Empréstimo Consignado" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.whatsapp}

CT13 - Validar perguntas frequentes empréstimo consignado em empréstimos
    [Tags]     CT-013    SZERO-1920    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Empréstimos" da duda deslogada
    E clico em "Empréstimo Consignado" da duda deslogada
    E clico em "Perguntas frequentes" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.emprestimo_consignado}

CT14 - Validar faq empréstimo dinheiro extra em empréstimos
    [Tags]     CT-014    SZERO-1921    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Empréstimos" da duda deslogada
    E clico em "Empréstimo Dinheiro Extra" da duda deslogada
    Então visualizo a FAQ    ${mensagem.dinheiro_extra}

CT15 - Validar faq empréstimo pessoal no cartão em empréstimos
    [Tags]     CT-015    SZERO-1924    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Empréstimos" da duda deslogada
    E clico em "Empréstimo Pessoal no Cartão" da duda deslogada
    Então visualizo a FAQ    ${mensagem.emprestimo_cartao}

CT16 - Validar redirecionamento pedir cartão consignado em empréstimos
    [Tags]     CT-016    SZERO-1910    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Empréstimos" da duda deslogada
    E clico em "Cartão Consignado" da duda deslogada
    E clico em "Pedir Cartão Consignado" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.whatsapp}

CT17 - Validar faq cartão consignado benefício em empréstimos
    [Tags]     CT-017    SZERO-1912    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Empréstimos" da duda deslogada
    E clico em "Cartão Consignado Benefício" da duda deslogada
    Então visualizo a FAQ    ${mensagem.faq_cartao_consignado_beneficios}

CT18 - Validar redirecionamento pedir empréstimo pessoal em empréstimos
    [Tags]     CT-018    SZERO-1926    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Empréstimos" da duda deslogada
    E clico em "Empréstimo Pessoal no Cartão" da duda deslogada
    E clico em "Pedir Empréstimo Pessoal" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.emprestimo_pessoal}

CT19 - Validar perguntas frequentes empréstimo pessoal em empréstimos
    [Tags]     CT-019    SZERO-1927    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Empréstimos" da duda deslogada
    E clico em "Empréstimo Pessoal no Cartão" da duda deslogada
    E clico em "Perguntas frequentes" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.duvidas_sobre_emprestimo}

CT20 - Validar faq saque aniversário FGTS em empréstimos
    [Tags]     CT-020    SZERO-1928    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Empréstimos" da duda deslogada
    E clico em "Saque Aniversário FGTS" da duda deslogada
    Então visualizo a FAQ   ${mensagem.faq_saque_fgts}

CT21 - Validar redirecionamento Pedir Saque Aniversário FGTS em empréstimos
    [Tags]     CT-021    SZERO-1929    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Empréstimos" da duda deslogada
    E clico em "Saque Aniversário FGTS" da duda deslogada
    E clico em "Pedir Saque Aniversário FGTS" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.whatsapp_saque_fgts}

CT22 - Validar perguntas frequentes saque aniversário FGTS em empréstimos
    [Tags]     CT-022    SZERO-1930    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Empréstimos" da duda deslogada
    E clico em "Saque Aniversário FGTS" da duda deslogada
    E clico em "Perguntas frequentes" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.perguntas_frequentes_saque_fgts}

CT23 - Validar faq mais sobre empréstimos em empréstimos
    [Tags]     CT-023    SZERO-1931    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Empréstimos" da duda deslogada
    E clico em "Mais sobre empréstimos" da duda deslogada
    Então visualizo a FAQ    ${mensagem.sobre_emprestimos}

CT24 - Validar faq consultar contratos em empréstimos
    [Tags]     CT-024    SZERO-1932    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Empréstimos" da duda deslogada
    E clico em "Mais sobre empréstimos" da duda deslogada
    E clico em "Consultar contratos" da duda deslogada
    Então visualizo a FAQ    ${mensagem.consultar_contratos}

CT25 - Validar redirecionamento buscar contratos em empréstimos
    [Tags]     CT-025    SZERO-1933    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Empréstimos" da duda deslogada
    E clico em "Mais sobre empréstimos" da duda deslogada
    E clico em "Consultar contratos" da duda deslogada
    E clico em "Buscar contratos" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.consulta_contrato}

CT26 - Validar faq portabilidade em empréstimos
    [Tags]     CT-026    SZERO-1934    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Empréstimos" da duda deslogada
    E clico em "Mais sobre empréstimos" da duda deslogada
    E clico em "Portabilidade" da duda deslogada
    Então visualizo a FAQ    ${mensagem.portabilidade_credito}

CT27 - Validar saiba mais portabilidade em empréstimos
    [Tags]     CT-027    SZERO-1935    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Empréstimos" da duda deslogada
    E clico em "Mais sobre empréstimos" da duda deslogada
    E clico em "Portabilidade" da duda deslogada
    E clico em "Saiba mais" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.portabilidade_credito}

CT28 - Validar faq refinanciamento em empréstimos
    [Tags]     CT-028    SZERO-1925    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Empréstimos" da duda deslogada
    E clico em "Mais sobre empréstimos" da duda deslogada
    E clico em "Refinanciamento" da duda deslogada
    Então visualizo a FAQ    ${mensagem.refinanciamento}

CT29 - Validar redirecionamento simular refinanciamento em empréstimos
    [Tags]     CT-029    SZERO-1936    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Empréstimos" da duda deslogada
    E clico em "Mais sobre empréstimos" da duda deslogada
    E clico em "Refinanciamento" da duda deslogada
    E clico em "Simular refinanciamento" da duda deslogada
    Então sou direcionado para a tela de Identificação

CT30 - Validar buscar loja help refinanciamento em empréstimos
    [Tags]     CT-030    SZERO-1937    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Empréstimos" da duda deslogada
    E clico em "Mais sobre empréstimos" da duda deslogada
    E clico em "Refinanciamento" da duda deslogada
    E clico em "Buscar Loja help!" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.atendimento_presencial}