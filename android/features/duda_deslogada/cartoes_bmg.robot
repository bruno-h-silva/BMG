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
    [Tags]     CT-001    SZERO-1741    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Digital" da duda deslogada
    Então visualizo a FAQ    ${mensagem.faq_cartao_digital}

CT02 - Validar pedir bmg digital em cartões bmg
    [Tags]     CT-002    SZERO-1743    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Digital" da duda deslogada
    E clico em "Pedir Bmg Digital" da duda deslogada
    Então sou direcionado para a tela de Identificação

CT03 - Validar saiba mais cartão bmg digital em cartões bmg
    [Tags]     CT-003    SZERO-1744    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Digital" da duda deslogada
    E clico em "Saiba mais" da duda deslogada com swipe
    Então sou redirecionado para a url    ${link.cartao_sem_anuidade}

CT04 - Validar faq cartão bmg multi em cartões bmg
    [Tags]     CT-004    SZERO-1748    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Multi" da duda deslogada
    Então visualizo a FAQ    ${mensagem.faq_cartao_multi}

CT05 - Validar texto hint cartão bmg multi em cartões bmg
    [Tags]     CT-005    SZERO-1749    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Multi" da duda deslogada
    E clico no hint ao lado da FAQ
    Então visualizo a FAQ    ${mensagem.faq_cartao_multi_hint}

CT06 - Validar faq programa mastercard surpreenda em cartões bmg
    [Tags]     CT-006    SZERO-1736    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Conhecer vantagens" da duda deslogada
    E clico em "Programa Mastercard® Surpreenda" da duda deslogada
    Então visualizo a FAQ    ${mensagem.faq_cartao_mastercard}

CT07 - Validar saiba mais mastercard surpreenda em cartões bmg
    [Tags]     CT-007    SZERO-1737    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Conhecer vantagens" da duda deslogada
    E clico em "Programa Mastercard® Surpreenda" da duda deslogada
    E clico em "Saiba mais" da duda deslogada
    Então sou redirecionado para a url                             ${link.surpreenda}

CT08 - Validar faq cartões bmg card em cartões bmg
    [Tags]     CT-008    SZERO-1738    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Card" da duda deslogada
    Então visualizo a FAQ    ${mensagem.faq_cartao_bmg_card}

CT09 - Validar texto hint cartão bmg card em cartões bmg
    [Tags]     CT-009    SZERO-1739    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Card" da duda deslogada
    E clico no hint ao lado da FAQ
    Então visualizo a FAQ                            ${mensagem.faq_cartao_sem_saldo}

CT10 - Validar saiba mais cartões bmg card em cartões bmg
    [Tags]     CT-010    SZERO-1740    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Card" da duda deslogada
    E clico em "Saiba mais" da duda deslogada
    Então sou redirecionado para a url                 ${link.consignado}

CT11 - Validar faq cashback em cartões bmg
    [Tags]     CT-011    SZERO-1732    eduardo.bazevedo
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Conhecer vantagens" da duda deslogada
    E clico em "Cashback" da duda deslogada
    Então visualizo a FAQ                         ${mensagem.faq_cashback}

CT12 - Validar faq conhecer cartões em cartões bmg
    [Tags]     CT-012    SZERO-1733    eduardo.bazevedo		  
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Conhecer vantagens" da duda deslogada
    E clico em "Cashback" da duda deslogada
    E clico em "Conhecer cartões" da duda deslogada
    Então visualizo a FAQ                         ${mensagem.faq_conhecer_cartoes}

CT13 - Validar faq desconto farmácia em cartões bmg
    [Tags]     CT-013    SZERO-1734    eduardo.bazevedo
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Conhecer vantagens" da duda deslogada
    E clico em "Desconto Farmácia" da duda deslogada
    Então visualizo a FAQ                         ${mensagem.faq_desconto_farmacia}
   
CT14 - Validar redirecionamento ver regulamento em cartões bmg
    [Tags]     CT-014    SZERO-1735    eduardo.bazevedo
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Conhecer vantagens" da duda deslogada
    E clico em "Desconto Farmácia" da duda deslogada
    E clico em "Ver regulamento" da duda deslogada
    Então sou redirecionado para a url                    ${link.ver_regulamento}

CT15 - Validar faq cartão vasco bmg em cartões bmg
    [Tags]     CT-015    SZERO-1759    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Times" da duda deslogada
    E clico em "Cartão Vasco Bmg" da duda deslogada
    Então visualizo a FAQ                            ${mensagem.faq_vasco}

CT16 - Validar saber mais cartão vasco bmg em cartões bmg
    [Tags]     CT-016    SZERO-1760    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Times" da duda deslogada
    E clico em "Cartão Vasco Bmg" da duda deslogada
    E clico em "Saber mais" da duda deslogada com swipe
    Então sou redirecionado para a url                 ${link.vasco}

CT17 - Validar faq cartão galo bmg em cartões bmg
    [Tags]     CT-017    SZERO-1763    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Times" da duda deslogada
    E clico em "Cartão Galo Bmg" da duda deslogada
    Então visualizo a FAQ                            ${mensagem.faq_galo}

CT18 - Validar saber mais cartão galo bmg em cartões bmg
    [Tags]     CT-018    SZERO-1764    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Times" da duda deslogada
    E clico em "Cartão Galo Bmg" da duda deslogada
    E clico em "Saber mais" da duda deslogada com swipe
    Então sou redirecionado para a url                 ${link.galo}

CT19 - Validar faq cartão vozão bmg em cartões bmg
    [Tags]     CT-019    SZERO-1767    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Times" da duda deslogada
    E clico em "Cartão Vozão Bmg" da duda deslogada
    Então visualizo a FAQ                            ${mensagem.faq_vozao}

CT20 - Validar saber mais cartão vozão bmg em cartões bmg
    [Tags]     CT-020    SZERO-1768    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Times" da duda deslogada
    E clico em "Cartão Vozão Bmg" da duda deslogada
    E clico em "Saber mais" da duda deslogada com swipe
    Então sou redirecionado para a url                 ${link.vozao}

CT21 - Validar faq cartão barcelona bmg em cartões bmg
    [Tags]     CT-021    SZERO-1771    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Times" da duda deslogada
    E clico em "Cartão Barcelona Bmg" da duda deslogada
    Então visualizo a FAQ                            ${mensagem.faq_barcelona}

CT22 - Validar saber mais cartão barcelona bmg em cartões bmg
    [Tags]     CT-022    SZERO-1772    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Times" da duda deslogada
    E clico em "Cartão Barcelona Bmg" da duda deslogada
    E clico em "Saber mais" da duda deslogada com swipe
    Então sou redirecionado para a url                 ${link.barcelona}

CT23 - Validar redirecionamento pedir bmg multi em cartões bmg
    [Tags]     CT-023    SZERO-1750    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Multi" da duda deslogada
    E clico em "Pedir Bmg Multi" da duda deslogada com swipe
    Então sou redirecionado para a url                 ${link.atendimento_presencial}

CT24 - Validar dúvidas frequentes cartão bmg multi em cartões bmg
    [Tags]     CT-024    SZERO-1751    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Multi" da duda deslogada
    E clico em "Dúvidas frequentes" da duda deslogada com swipe
    Então sou redirecionado para a url                 ${link.multi}

CT25 - Validar abrir minha conta cartão barcelona bmg em cartões bmg
    [Tags]     CT-025    SZERO-1773    thiago.campos
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Times" da duda deslogada
    E clico em "Cartão Barcelona Bmg" da duda deslogada
    E clico em "Abrir minha conta" da duda deslogada com swipe
    Então sou direcionado para a tela de Identificação

CT26 - Validar baixar corinthians bmg android em cartões bmg
    [Tags]     CT-026    SZERO-1757    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Times" da duda deslogada
    E clico em "Cartão Corinthians Bmg" da duda deslogada
    E clico em "Baixar Corinthians Bmg Android" da duda deslogada com swipe
    Então sou direcionado para a página da Google Play para instalar o app "Corinthians Bmg cartão da fiel"

CT27 - Validar cartão corinthians bmg ios em cartões bmg
    [Tags]     CT-027    SZERO-1758    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Times" da duda deslogada
    E clico em "Cartão Corinthians Bmg" da duda deslogada
    E clico em "Baixar Corinthians Bmg iOS" da duda deslogada com swipe
    Então sou redirecionado para a página da App Store

CT28 - Validar saiba mais cartão bmg benefício em cartões bmg
    [Tags]     CT-028    SZERO-1747    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Consignado Benefício" da duda deslogada
    E clico em "Saiba mais" da duda deslogada com swipe
    Então sou redirecionado para a url                 ${link.cartao_bmg_beneficio}

CT29 - Validar baixar galo bmg ios em cartões bmg
    [Tags]     CT-029    SZERO-1766    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Times" da duda deslogada
    E clico em "Cartão Galo Bmg" da duda deslogada
    E clico em "Baixar Galo Bmg iOS" da duda deslogada com swipe
    Então sou redirecionado para a página da App Store

CT30 - Validar baixar vozão bmg android em cartões bmg
    [Tags]     CT-030    SZERO-1769    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Times" da duda deslogada
    E clico em "Cartão Vozão Bmg" da duda deslogada
    E clico em "Bmg Android" da duda deslogada com swipe
    Então sou direcionado para a página da Google Play para instalar o app "Vozão Bmg: Banco digital"

CT31 - Validar faq cartão bmg mais em cartões bmg
    [Tags]     CT-031    SZERO-1752    leonardo.mesquita
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Mais" da duda deslogada
    Então visualizo a FAQ			${mensagem.faq_cartoes_bmg_mais}

CT32 - Validar redirecionamento ver lojas help em cartões bmg
    [Tags]     CT-032    SZERO-1753    leonardo.mesquita
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Mais" da duda deslogada
    E clico em "Ver Lojas Help" da duda deslogada com swipe
    Então sou redirecionado para a url	       ${link.atendimento_presencial}

CT33 - Validar saiba mais cartão bmg mais em cartões bmg
    [Tags]     CT-033    SZERO-1754    leonardo.mesquita
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Mais" da duda deslogada
    E clico em "Saiba mais" da duda deslogada com swipe
    Então sou redirecionado para a url	       ${link.saiba_mais}

CT34 - Validar faq cartão corinthians bmg em cartões bmg
    [Tags]     CT-034    SZERO-1755    leonardo.mesquita
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Times" da duda deslogada
    E clico em "Cartão Corinthians Bmg" da duda deslogada
    Então visualizo a FAQ	              ${mensagem.faq_cartoes_corithians_bmg}

CT35 - Validar saber mais cartão corinthians bmg em cartões bmg
    [Tags]     CT-035    SZERO-1756    leonardo.mesquita
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Times" da duda deslogada
    E clico em "Cartão Corinthians Bmg" da duda deslogada
    E clico em "Saber mais" da duda deslogada com swipe
    Então sou redirecionado para a url	       ${link.saber_mais_corinthians_bmg}

CT36 - Validar texto hint cartão bmg digital em cartões bmg
    [Tags]     CT-036    SZERO-1742    eduardo.bazevedo
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Digital" da duda deslogada
    E clico no hint ao lado da FAQ
    Então visualizo a FAQ                            ${mensagem.faq_hint_cartoes}
	
CT37 - Validar faq cartão bmg benefício em cartões bmg
    [Tags]     CT-037    SZERO-1745    eduardo.bazevedo	
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Consignado Benefício" da duda deslogada
    Então visualizo a FAQ                           ${mensagem.faq_cartao_consignado_beneficio}

CT38 - Validar redirecionamento pedir bmg benefício em cartões bmg
    [Tags]     CT-038    SZERO-1746    eduardo.bazevedo
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Consignado Benefício" da duda deslogada
    E clico em "Pedir Bmg Benefício" da duda deslogada com swipe
    Então sou redirecionado para a url    	          ${cartoes_bmg.url.url_whatsapp}

CT39 - Validar baixar vasco bmg android em cartões bmg
    [Tags]     CT-0319    SZERO-1761    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Times" da duda deslogada
    E clico em "Cartão Vasco Bmg" da duda deslogada
    E clico em "Baixar Vasco Bmg Android" da duda deslogada com swipe
    Então sou direcionado para a página da Google Play para instalar o app "Vasco Bmg: Cartão do gigante"

CT40 - Validar baixar vasco bmg ios em cartões bmg
    [Tags]     CT-040    SZERO-1762    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Times" da duda deslogada
    E clico em "Cartão Vasco Bmg" da duda deslogada
    E clico em "Baixar Vasco Bmg iOS" da duda deslogada com swipe
    Então sou redirecionado para a página da App Store

CT41 - Validar baixar galo bmg android em cartões bmg
    [Tags]     CT-041    SZERO-1765    vinicius.franca
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Times" da duda deslogada
    E clico em "Cartão Galo Bmg" da duda deslogada
    E clico em "Baixar Galo Bmg Android" da duda deslogada com swipe
    Então sou direcionado para a página da Google Play para instalar o app "Galo Bmg: cartão do atleticano"

CT42 - Validar baixar vozão bmg ios em cartões bmg
    [Tags]     CT-042    SZERO-1770    leonardo.mesquita
    Dado que acessei a Duda Deslogada
    Quando clico no botão "Iniciar atendimento"
    E clico em "Cartões Bmg" da duda deslogada
    E clico em "Cartão Bmg Times" da duda deslogada
    E clico em "Cartão Vozão Bmg" da duda deslogada
    E clico em "Bmg iOS" da duda deslogada com swipe
    Então sou redirecionado para a página da App Store
