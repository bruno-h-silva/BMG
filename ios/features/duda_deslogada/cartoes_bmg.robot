*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App
Test Teardown     Close App

*** Variables ***
${cartoes_bmg}        ${duda_deslogada.cartoes_bmg}
${mensagem}           ${duda_deslogada.cartoes_bmg.mensagem}
${link}               ${duda_deslogada.cartoes_bmg.url}

*** Test Cases ***
CT01 - Validar faq cartão bmg digital em cartões bmg
    [Tags]     CT-001    SZERO-1784    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Digital" da duda deslogada
    Então visualizo a FAQ     ${mensagem.faq_cartao_digital}

CT02 - Validar saiba mais cartão bmg digital em cartões bmg
    [Tags]     CT-002    SZERO-1787   vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Digital" da duda deslogada
    E clico em "Saiba mais" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.cartao_sem_anuidade}

CT03 - Validar faq cartão bmg multi em cartões bmg
    [Tags]     CT-003    SZERO-1791    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Multi" da duda deslogada
    Então visualizo a FAQ    ${mensagem.faq_cartao_multi}

CT04 - Validar saiba mais mastercard surpreenda em cartões bmg
    [Tags]     CT-004    SZERO-1779    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Conhecer vantagens" da duda deslogada
    E clico em "Programa Mastercard® Surpreenda" da duda deslogada
    E clico em "Saiba mais" da duda deslogada
    Então a Duda me redireciona para a URL    ${link.surpreenda}


CT05 - Validar faq programa mastercard surpreenda em cartões bmg
    [Tags]     CT-005    SZERO-1778    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Conhecer vantagens" da duda deslogada
    E clico em "Programa Mastercard® Surpreenda" da duda deslogada
    Então visualizo a FAQ    ${mensagem.faq_cartao_mastercard}

CT06 - Validar faq cartões bmg card em cartões bmg
    [Tags]     CT-006    SZERO-1780    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Card" da duda deslogada
    Então visualizo a FAQ    ${mensagem.faq_cartao_bmg_card}

CT07 - Validar texto hint cartão bmg card em cartões bmg
    [Tags]     CT-007    SZERO-1781    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Card" da duda deslogada
    E clico no hint ao lado da FAQ para Duda deslogada
    Então visualizo a FAQ                            ${mensagem.faq_cartao_sem_saldo}

CT08 - Validar faq cashback em cartões bmg
    [Tags]     CT-008    SZERO-1774    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Conhecer vantagens" da duda deslogada
    E clico em "Cashback" da duda deslogada
    Então visualizo a FAQ                         ${mensagem.faq_cashback}

CT09 - Validar saiba mais cartões bmg card em cartões bmg
    [Tags]     CT-009    SZERO-1783    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Card" da duda deslogada
    E clico em "Saiba mais" da duda deslogada
    Então a Duda me redireciona para a URL            ${link.consignado}

CT10 - Validar faq conhecer cartões em cartões bmg
    [Tags]     CT-010    SZERO-1775    vinicius.franca	  
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Conhecer vantagens" da duda deslogada
    E clico em "Cashback" da duda deslogada
    E clico em "Conhecer cartões" da duda deslogada
    Então visualizo a FAQ                             ${mensagem.faq_conhecer_cartoes}

CT11 - Validar faq desconto farmácia em cartões bmg
    [Tags]     CT-011    SZERO-1776    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg"
    E clico em "Conhecer vantagens" da duda deslogada
    E clico em "Desconto Farmácia" da duda deslogada
    Então visualizo a FAQ                         ${mensagem.faq_desconto_farmacia}
   
CT12 - Validar redirecionamento ver regulamento em cartões bmg
    [Tags]     CT-012    SZERO-1777    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg"
    E clico em "Conhecer vantagens" da duda deslogada
    E clico em "Desconto Farmácia" da duda deslogada
    E clico em "Ver regulamento" da duda deslogada
    Então a Duda me redireciona para a URL                    ${link.ver_regulamento}

CT13 - Validar faq cartão vasco bmg em cartões bmg
    [Tags]     CT-013    SZERO-1803    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg"
    E clico em "Cartão Bmg Times" da duda deslogada
    E clico em "Cartão Vasco Bmg" da duda deslogada
    Então visualizo a FAQ                            ${mensagem.faq_vasco}

CT14 - Validar saber mais cartão vasco bmg em cartões bmg
    [Tags]     CT-014    SZERO-1804    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg"
    E clico em "Cartão Bmg Times" da duda deslogada
    E clico em "Cartão Vasco Bmg" da duda deslogada
    E clico em "Saber mais" da duda deslogada
    Então a Duda me redireciona para a URL                ${link.vasco}

CT15 - Validar faq cartão galo bmg em cartões bmg
    [Tags]     CT-015    SZERO-1807    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg"
    E clico em "Cartão Bmg Times" da duda deslogada
    E clico em "Cartão Galo Bmg" da duda deslogada
    Então visualizo a FAQ                            ${mensagem.faq_galo}

CT16 - Validar saber mais cartão galo bmg em cartões bmg
    [Tags]     CT-016    SZERO-1808    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg"
    E clico em "Cartão Bmg Times" da duda deslogada
    E clico em "Cartão Galo Bmg" da duda deslogada
    E clico em "Saber mais" da duda deslogada
    Então a Duda me redireciona para a URL                ${link.galo}

CT17 - Validar faq cartão vozão bmg em cartões bmg
    [Tags]     CT-017    SZERO-1811    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg"
    E clico em "Cartão Bmg Times" da duda deslogada
    E clico em "Cartão Vozão Bmg" da duda deslogada
    Então visualizo a FAQ                            ${mensagem.faq_vozao}

CT18 - Validar saber mais cartão vozão bmg em cartões bmg
    [Tags]     CT-018    SZERO-1812    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg"
    E clico em "Cartão Bmg Times" da duda deslogada
    E clico em "Cartão Vozão Bmg" da duda deslogada
    E clico em "Saber mais" da duda deslogada
    Então a Duda me redireciona para a URL                 ${link.vozao}

CT19 - Validar faq cartão barcelona bmg em cartões bmg
    [Tags]     CT-019    SZERO-1815    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg"
    E clico em "Cartão Bmg Times" da duda deslogada
    E clico em "Cartão Barcelona Bmg" da duda deslogada
    Então visualizo a FAQ                            ${mensagem.faq_barcelona}

CT20 - Validar saber mais cartão barcelona bmg em cartões bmg
    [Tags]     CT-020    SZERO-1816    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg"
    E clico em "Cartão Bmg Times" da duda deslogada
    E clico em "Cartão Barcelona Bmg" da duda deslogada
    E clico em "Saber mais" da duda deslogada
    Então a Duda me redireciona para a URL                ${link.barcelona}

CT21 - Validar redirecionamento pedir bmg multi em cartões bmg
    [Tags]     CT-021    SZERO-1793    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Multi" da duda deslogada
    E clico em "Pedir Bmg Multi" da duda deslogada
    Então a Duda me redireciona para a URL                ${link.atendimento_presencial}

CT22 - Validar dúvidas frequentes cartão bmg multi em cartões bmg
    [Tags]     CT-022    SZERO-1794    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Multi" da duda deslogada
    E clico em "Dúvidas frequentes" da duda deslogada
    Então a Duda me redireciona para a URL                ${link.multi}

CT23 - Validar abrir minha conta cartão barcelona bmg em cartões bmg
    [Tags]     CT-023    SZERO-1817    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg"
    E clico em "Cartão Bmg Times" da duda deslogada
    E clico em "Cartão Barcelona Bmg" da duda deslogada
    E clico em "Abrir minha conta" da duda deslogada
    Então sou direcionado para a tela de Identificação

CT24 - Validar baixar corinthians bmg android em cartões bmg
    [Tags]     CT-024    SZERO-1800    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg"
    E clico em "Cartão Bmg Times" da duda deslogada
    E clico em "Cartão Corinthians Bmg" da duda deslogada
    E clico em "Baixar Corinthians Bmg Android" da duda deslogada
    Então sou direcionado para a página da Google Play

CT25 - Validar cartão corinthians bmg ios em cartões bmg
    [Tags]     CT-025    SZERO-1802    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Times" da duda deslogada
    E clico em "Cartão Corinthians Bmg" da duda deslogada
    E clico em "Baixar Corinthians Bmg iOS" da duda deslogada
    Então sou redirecionado para a página da App Store

CT26 - Validar saiba mais cartão bmg benefício em cartões bmg
    [Tags]     CT-026    SZERO-1790    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg"
    E clico em "Cartão Consignado Benefício" da duda deslogada
    E clico em "Saiba mais" da duda deslogada
    Então a Duda me redireciona para a URL                 ${link.cartao_bmg_beneficio}

CT27 - Validar baixar galo bmg ios em cartões bmg
    [Tags]     CT-027    SZERO-1810    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Times" da duda deslogada
    E clico em "Cartão Galo Bmg" da duda deslogada
    E clico em "Baixar Galo Bmg iOS" da duda deslogada
    Então sou redirecionado para a página da App Store

CT28 - Validar baixar vozão bmg android em cartões bmg
    [Tags]     CT-028    SZERO-1813    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Times" da duda deslogada
    E clico em "Cartão Vozão Bmg" da duda deslogada
    E clico em "Baixar Vozão"
    Então sou direcionado para a página da Google Play

CT29 - Validar faq cartão bmg mais em cartões bmg
    [Tags]     CT-029    SZERO-1795    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Mais" da duda deslogada
    Então visualizo a FAQ           ${mensagem.faq_cartoes_bmg_mais}

CT30 - Validar redirecionamento ver lojas help em cartões bmg
    [Tags]     CT-030    SZERO-1796    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Mais" da duda deslogada
    E clico em "Ver Lojas Help" da duda deslogada
    Então a Duda me redireciona para a URL         ${link.atendimento_presencial}

CT31 - Validar saiba mais cartão bmg mais em cartões bmg
    [Tags]     CT-031    SZERO-1797    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Mais" da duda deslogada
    E clico em "Saiba mais" da duda deslogada
    Então a Duda me redireciona para a URL	       ${link.saiba_mais}

CT32 - Validar faq cartão corinthians bmg em cartões bmg
    [Tags]     CT-032    SZERO-1798    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Times" da duda deslogada
    E clico em "Cartão Corinthians Bmg" da duda deslogada
    Então visualizo a FAQ	              ${mensagem.faq_cartoes_corithians_bmg}

CT33 - Validar saber mais cartão corinthians bmg em cartões bmg
    [Tags]     CT-033    SZERO-1799    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Times" da duda deslogada
    E clico em "Cartão Corinthians Bmg" da duda deslogada
    E clico em "Saber mais" da duda deslogada
    Então a Duda me redireciona para a URL	       ${link.saber_mais_corinthians_bmg}

CT34 - Validar texto hint cartão bmg digital em cartões bmg
    [Tags]     CT-034    SZERO-1785    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Digital" da duda deslogada
    E clico no hint ao lado da FAQ
    Então visualizo a FAQ                            ${mensagem.faq_hint_cartoes}
	
CT35 - Validar faq cartão bmg benefício em cartões bmg
    [Tags]     CT-035    SZERO-1788    vinicius.franca	
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Consignado Benefício" da duda deslogada
    Então visualizo a FAQ                           ${mensagem.faq_cartao_consignado_beneficios}

CT36 - Validar redirecionamento pedir bmg benefício em cartões bmg
    [Tags]     CT-036    SZERO-1789    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Consignado Benefício" da duda deslogada
    E clico em "Pedir Bmg Benefício" da duda deslogada
    Então a Duda me redireciona para a URL    	          ${link.url_whatsapp}

CT37 - Validar baixar vasco bmg android em cartões bmg
    [Tags]     CT-037    SZERO-1805    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Times" da duda deslogada
    E clico em "Cartão Vasco Bmg" da duda deslogada
    E clico em "Baixar Vasco Bmg Android" da duda deslogada
    Então sou direcionado para a página da Google Play

CT38 - Validar baixar vasco bmg ios em cartões bmg
    [Tags]     CT-038    SZERO-1806    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Times" da duda deslogada
    E clico em "Cartão Vasco Bmg" da duda deslogada
    E clico em "Baixar Vasco Bmg iOS" da duda deslogada
    Então sou redirecionado para a página da App Store

CT39 - Validar baixar galo bmg android em cartões bmg
    [Tags]     CT-039    SZERO-1809    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Times" da duda deslogada
    E clico em "Cartão Galo Bmg" da duda deslogada
    E clico em "Baixar Galo Bmg Android" da duda deslogada
    Então sou direcionado para a página da Google Play

CT40 - Validar baixar vozão bmg ios em cartões bmg
    [Tags]     CT-040    SZERO-1814    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Times" da duda deslogada
    E clico em "Cartão Vozão Bmg" da duda deslogada
    E clico em "Baixar Vozão iOS"    
    Então sou redirecionado para a página da App Store

CT41 - Validar pedir bmg digital em cartões bmg
    [Tags]     CT-041    SZERO-1786    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg"
    E clico em "Cartão Bmg Digital" da duda deslogada
    E clico em "Pedir Bmg Digital" da duda deslogada
    Então sou direcionado para a tela de Identificação

CT42 - Validar redirecionamento pedir bmg card em cartões bmg
    [Tags]     CT-042    SZERO-1782    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg"
    E clico em "Cartão Bmg Card" da duda deslogada
    E clico em "Saiba mais" da duda deslogada
    Então a Duda me redireciona para a URL     ${link.consignado}

CT43 - Validar texto hint cartão bmg multi em cartões bmg
    [Tags]     CT-043    SZERO-1792    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Multi" da duda deslogada
    E clico no hint ao lado da FAQ
    Então visualizo a FAQ    ${mensagem.hint_cartao_multi}