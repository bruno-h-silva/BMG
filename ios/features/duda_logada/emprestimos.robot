*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
# massa cenários positivos
${emprestimos}              ${duda.emprestimos}
${mensagem}                 ${duda.emprestimos.mensagem}
${portabilidade}            ${duda.emprestimos.portabilidade}
${cartao_consignado}        ${duda.emprestimos.cartao_consignado}
${emprestimo_consignado}    ${duda.emprestimos.emprestimo_consignado}
${financiamento}            ${duda.emprestimos.financiamento}

*** Test Cases ***
CT01 - Validar exibição faq empréstimos  
    [Tags]     CT-001   SZERO-1959    bruno.hsilva    duda_logada
    Dado que realizei uma pesquisa na duda       ${emprestimos.cpf}      ${emprestimos.senha}       ${emprestimos.pesquisar_emprestimos}
    Então visualizo um FAQ                        ${mensagem.faq_emprestimos}

CT02 - Validar exibição faq cartão consignado
    [Tags]     CT-002   SZERO-1960    bruno.hsilva
    Dado que realizei uma pesquisa na duda       ${emprestimos.cpf2}      ${emprestimos.senha}       ${emprestimos.pesquisar_emprestimos}
    Quando clico em cartao consignado
    Então visualizo um FAQ                        ${cartao_consignado.mensagem.faq} 


CT03 - Validar visualização faq hint cartão consignado
    [Tags]     CT-003   SZERO-1961    bruno.hsilva
    Dado que realizei uma pesquisa na duda       ${emprestimos.cpf3}      ${emprestimos.senha}       ${emprestimos.pesquisar_emprestimos}
    Quando clico em cartao consignado
    E clico no hint ao lado da FAQ
    Então visualizo um FAQ                        ${cartao_consignado.mensagem.hint}

CT04 - Validar fechar hint cartão consignado
    [Tags]     CT-004   SZERO-1962   bruno.hsilva
    Dado que realizei uma pesquisa na duda       ${emprestimos.cpf4}      ${emprestimos.senha}       ${emprestimos.pesquisar_emprestimos}
    Quando clico em cartao consignado
    E clico no hint ao lado da FAQ
    E clico no 'X' no canto superior direito
    Então não visualizo mais o FAQ                ${cartao_consignado.mensagem.hint}

CT05 - Validar entendi hint cartão consignado
    [Tags]     CT-005   SZERO-1963    bruno.hsilva
    Dado que realizei uma pesquisa na duda       ${emprestimos.cpf5}      ${emprestimos.senha}       ${emprestimos.pesquisar_emprestimos}
    Quando clico em cartao consignado
    E clico no hint ao lado da FAQ
    E clico no botão 'Entendi' da hint
    Então não visualizo mais o FAQ                ${cartao_consignado.mensagem.hint}

CT06 - Validar solicitar meu Bmg Card
    [Tags]     CT-006   SZERO-1964    bruno.hsilva
    Dado que realizei uma pesquisa na duda        ${emprestimos.cpf6}      ${emprestimos.senha}       ${emprestimos.pesquisar_emprestimos}
    Quando clico em cartao consignado
    Então sou redirecionado para a tela           ${cartao_consignado.tela_bmgCard}

CT10 - Validar exibição do faq de empréstimo consignado 
    [Tags]     CT-010   SZERO-1969    bruno.hsilva
    Dado que realizei uma pesquisa na duda       ${emprestimos.cpf7}      ${emprestimos.senha}       ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Empréstimo Consignado"
    Então visualizo um FAQ                        ${emprestimo_consignado.mensagem.faq}

CT11 - Validar Empréstimo consignado - Hint - Texto
    [Tags]     CT-011   SZERO-1970    bruno.hsilva
    Dado que realizei uma pesquisa na duda       ${emprestimos.cpf8}      ${emprestimos.senha}       ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Empréstimo Consignado"
    E clico no hint ao lado da FAQ
    Então visualizo um FAQ                        ${emprestimo_consignado.mensagem.hint}

CT12 - Validar Empréstimo consignado - Hint - Entendi
    [Tags]     CT-012   SZERO-1972    vinicius.franca
    Dado que realizei uma pesquisa na duda       ${emprestimos.cpf9}      ${emprestimos.senha}       ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Empréstimo Consignado"
    E clico no hint ao lado da FAQ
    E clico no botão 'Entendi' da hint
    Então visualizo um FAQ                        ${emprestimo_consignado.mensagem.faq}

CT13 - Validar o redirecionamento Pedir Cartão Beneficio direto no menu Cartão Benefício
    [Tags]     CT-013   SZERO-818    vinicius.franca
    Dado que realizei uma pesquisa na duda                            ${emprestimos.cpf10}      ${emprestimos.senha}        ${cartao_consignado.pesquisar_cartao_beneficio}
    Quando clico em "Pedir Cartão Benefício" de emprestimos
    Então a Duda me redireciona para a URL                            ${cartao_consignado.url.pedir_cartao_beneficio}

CT14 - Validar o redirecionamento Dúvidas Frequentes no menu Cartão Benefício
    [Tags]     CT-014   SZERO-821    vinicius.franca
    Dado que realizei uma pesquisa na duda                            ${emprestimos.cpf11}       ${emprestimos.senha}        ${cartao_consignado.pesquisar_cartao_beneficio}
    Quando clico em "Dúvidas frequentes" de emprestimos
    Então a Duda me redireciona para a URL                            ${cartao_consignado.url.duvidas_frequentes}

CT15 - Validar o redirecionamento Pedir Cartão Beneficio no menu Cartão Benefício 
    [Tags]     CT-015   SZERO-816    vinicius.franca
    Dado que realizei uma pesquisa na duda                            ${emprestimos.cpf12}       ${emprestimos.senha}        ${cartao_consignado.pesquisar_cartao_beneficio}
    Quando clico em "Conhecer vantagens" de emprestimos
    E clico em "Pedir Cartão Benefício" de emprestimos 
    Então a Duda me redireciona para a URL                            ${cartao_consignado.url.pedir_cartao_beneficio}

CT16 - Validar faq portabilidade de crédito
    [Tags]     CT-016   SZERO-1977    leonardo.mesquita
    Dado que realizei uma pesquisa na duda                ${emprestimos.cpf13}       ${emprestimos.senha}        ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Portabilidade" com swipe lateral
	E clico em "Portabilidade de Crédito" de portabilidade
    Então visualizo um FAQ                                ${mensagem.faq_portabilidade_credito}

CT17 - Validar texto hint portabilidade de crédito
    [Tags]     CT-017   SZERO-1978    vinicius.franca
    Dado que realizei uma pesquisa na duda                                        ${emprestimos.cpf14}      ${emprestimos.senha}        ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Portabilidade" com swipe lateral
	E clico em "Portabilidade de Crédito" de portabilidade
    E clico no hint ao lado da FAQ
    Então visualizo um FAQ                        ${portabilidade.mensagem.hint}

CT18 - Validar portabilidade do salário
    [Tags]     CT-018   SZERO-1976    vinicius.franca
    Dado que realizei uma pesquisa na duda                                        ${emprestimos.cpf15}      ${emprestimos.senha}        ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Portabilidade" com swipe lateral
	E clico em "Portabilidade do Salário"
    Então sou redirecionado a Transbordo Humano da Duda Logada      ${mensagem.whatsapp}

# CT19 - Validar faq empréstimo com garantia em empréstimos
#     [Tags]     CT-019   SZERO-1981    vinicius.franca
#     Dado que realizei uma pesquisa na Duda                            ${emprestimos.cpf16}      ${emprestimos.senha}        ${emprestimos.pesquisar_emprestimos}
#     Quando clico no botão "Empréstimo com garantia" com swipe lateral
#     Então visualizo a FAQ                                             ${mensagem.faq_emprestimo_garantia}

# CT20 - Validar hint texto empréstimo com garantia em empréstimos
#     [Tags]     CT-020   SZERO-1982    vinicius.franca
#     Dado que realizei uma pesquisa na Duda        ${emprestimos.cpf17}      ${emprestimos.senha}        ${emprestimos.pesquisar_emprestimos}
#     Quando clico no botão "Empréstimo com garantia" com swipe lateral
#     E clico no hint ao lado da FAQ
#     Então visualizo a FAQ    ${mensagem.faq_emprestimo_garantia_hint}

# CT21 - Validar fazer simulação empréstimo com garantia em empréstimos
#     [Tags]     CT-021   SZERO-1983    vinicius.franca
#     Dado que realizei uma pesquisa na Duda        ${emprestimos.cpf18}      ${emprestimos.senha}        ${emprestimos.pesquisar_emprestimos}
#     Quando clico no botão "Empréstimo com garantia" com swipe lateral
#     E clico em "Fazer simulação"
#     Então a Duda me redireciona para a URL    ${emprestimos.url.simular_bem}

# CT22 - Validar simular com veículo como garantia em empréstimos
#     [Tags]     CT-022   SZERO-1984    thiago.campos
#     Dado que realizei uma pesquisa na Duda        ${emprestimos.cpf20}      ${emprestimos.senha}        ${emprestimos.pesquisar_emprestimos}
#     Quando clico no botão "Empréstimo com garantia" com swipe lateral
#     E clico em "Simular com veículo como garantia" com swipe lateral para a esquerda
#     Então a Duda me redireciona para a URL    ${emprestimos.url.simulador_emprestimo_auto}

# CT23 - Validar simular com imóvel como garantia em empréstimos
#     [Tags]     CT-023   SZERO-1985    thiago.campos
#     Dado que realizei uma pesquisa na Duda        ${emprestimos.cpf21}      ${emprestimos.senha}        ${emprestimos.pesquisar_emprestimos}
#     Quando clico no botão "Empréstimo com garantia" com swipe lateral
#     E clico em "Simular com imóvel como garantia" com swipe lateral para a esquerda
#     Então a Duda me redireciona para a URL    ${emprestimos.url.simulador_emprestimo_imovel}

# CT24 - Validar saiba mais empréstimo com garantia em empréstimos
#     [Tags]     CT-024   SZERO-1986    thiago.campos
#     Dado que realizei uma pesquisa na Duda        ${emprestimos.cpf22}      ${emprestimos.senha}        ${emprestimos.pesquisar_emprestimos}
#     Quando clico no botão "Empréstimo com garantia" com swipe lateral
#     E clico em "Saiba mais" de emprestimos
#     Então a Duda me redireciona para a URL    ${emprestimos.url.emprestimo_com_garantia}

CT25 - Validar solicitar agora antecipação saque aniversário em empréstimos
    [Tags]     CT-025   SZERO-1992    leonardo.mesquita
    Dado que realizei uma pesquisa na duda                   ${emprestimos.cpf23}      ${emprestimos.senha}         ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Antecipação de Saque Aniversário" com swipe lateral
    E clico em "Solicitar agora" de emprestimos       
    Então sou redirecionado para a tela           	         ${mensagem.tela_antecipacao_saque_aniversario}

CT26 - Validar encontrar lojas help antecipação saque aniversário em empréstimos
    [Tags]     CT-026   SZERO-1993    leonardo.mesquita
    Dado que realizei uma pesquisa na duda                    ${emprestimos.cpf24}      ${emprestimos.senha}         ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Antecipação de Saque Aniversário" com swipe lateral
    E clico em "Encontrar loja help!" de emprestimos    
    Então a Duda me redireciona para a URL            	          ${emprestimos.url.url_lojas_help}      

CT27 - Validar redirecionamento solicitar portabilidade do pix em empréstimos
    [Tags]     CT-027   SZERO-1994    leonardo.mesquita
    Dado que realizei uma pesquisa na duda                    ${emprestimos.cpf25}      ${emprestimos.senha}         ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Portabilidade" com swipe lateral
    E clico em "Portabilidade do Pix" de portabilidade
    E clico em "Solicitar portabilidade"    
    Então sou redirecionado para a tela            	          ${mensagem.home_pix}     

CT28 - Validar agora não portabilidade do pix em empréstimos
    [Tags]     CT-028   SZERO-1995    leonardo.mesquita
    Dado que realizei uma pesquisa na duda                    ${emprestimos.cpf26}      ${emprestimos.senha}         ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Portabilidade" com swipe lateral
    E clico em "Portabilidade do Pix" de portabilidade
    E seleciono a opção de "Agora não"                               ${mensagem.agora_nao}
    Então vejo a mensagem de despedida da Duda: "Tudo bem! Se precisar, é só chamar!"    ${mensagem.duda_despedida}

CT29 - Validar redirecionamento pedir empréstimo pessoal em empréstimos
    [Tags]     CT-029   SZERO-1996    leonardo.mesquita
    Dado que realizei uma pesquisa na duda                    ${emprestimos.cpf27}      ${emprestimos.senha}         ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Empréstimo pessoal" com swipe lateral
    E clico em "Pedir Empréstimo Pessoal" da lista
    Então sou redirecionado para a tela            	          ${mensagem.tela_emprestimo_pessoal}     

CT30 - Validar faq refinanciamento
    [Tags]     CT-030   SZERO-1973    vinicius.franca
    Dado que realizei uma pesquisa na Duda        ${emprestimos.cpf27}      ${emprestimos.senha}        ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Refinanciamento" com swipe lateral
    Então visualizo a FAQ                         ${mensagem.faq_refinanciamento}

CT31 - Validar texto hint refinanciamento
    [Tags]     CT-031   SZERO-1974    vinicius.franca
    Dado que realizei uma pesquisa na Duda        ${emprestimos.cpf28}      ${emprestimos.senha}        ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Refinanciamento" com swipe lateral
    E clico no hint ao lado da FAQ
    Então visualizo a FAQ                         ${mensagem.faq_hint_refinanciamento}

CT32 - Validar buscar uma loja help refinanciamento
    [Tags]     CT-032   SZERO-1975    vinicius.franca
    Dado que realizei uma pesquisa na Duda            ${emprestimos.cpf29}      ${emprestimos.senha}        ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Refinanciamento" com swipe lateral
    E clico em "Buscar uma loja help!" de emprestimos  
    Então a Duda me redireciona para a URL               ${emprestimos.url.refinanciamento_loja_help}

CT33 - Validar faq empréstimo pessoal em empréstimos
    [Tags]     CT-033   SZERO-1979    vinicius.franca
    Dado que realizei uma pesquisa na Duda        ${emprestimos.cpf30}      ${emprestimos.senha}        ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Empréstimo pessoal" com swipe lateral
    Então visualizo a FAQ    ${mensagem.faq_emprestimo_pessoal}

CT34 - Validar dúvidas frequentes empréstimo pessoal em empréstimos
    [Tags]     CT-034   SZERO-1980    vinicius.franca
    Dado que realizei uma pesquisa na Duda        ${emprestimos.cpf31}      ${emprestimos.senha}        ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Empréstimo pessoal" com swipe lateral
    E clico em "Dúvidas frequentes" de emprestimos
    Então a Duda me redireciona para a URL    ${emprestimos.url.duvida_emprestimo_pessoal}

CT35 - Validar faq consultar contratos em empréstimos
    [Tags]     CT-035   SZERO-1987    vinicius.franca
    Dado que realizei uma pesquisa na Duda        ${emprestimos.cpf32}      ${emprestimos.senha}        ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Consultar contratos" com swipe lateral
    Então visualizo a FAQ    ${mensagem.faq_consultar_contratos}

CT36 - Validar buscar contratos consultar contratos em empréstimos
    [Tags]     CT-036   SZERO-1988    vinicius.franca
    Dado que realizei uma pesquisa na Duda        ${emprestimos.cpf33}      ${emprestimos.senha}        ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Consultar contratos" com swipe lateral
    E clico em "Buscar contratos" de emprestimos
    Então a Duda me redireciona para a URL    ${emprestimos.url.consulta_emprestimo}

CT37 - Validar hint texto antecipação saque aniversário em empréstimos
    [Tags]     CT-037   SZERO-1990    vinicius.franca
    Dado que realizei uma pesquisa na Duda        ${emprestimos.cpf34}      ${emprestimos.senha}        ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Antecipação de Saque Aniversário" com swipe lateral
    E clico no hint ao lado da FAQ
    Então visualizo a FAQ    ${mensagem.faq_saque_aniversario_hint}

CT38 - Validar faq antecipação saque aniversário em empréstimos
    [Tags]     CT-038   SZERO-1989    vinicius.franca
    Dado que realizei uma pesquisa na Duda        ${emprestimos.cpf35}      ${emprestimos.senha}        ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Antecipação de Saque Aniversário" com swipe lateral
    Então visualizo a FAQ    ${mensagem.faq_saque_aniversario}

CT39 - Validar quero saber mais antecipação saque aniversário em empréstimos
    [Tags]     CT-039   SZERO-1991    vinicius.franca
    Dado que realizei uma pesquisa na Duda        ${emprestimos.cpf36}      ${emprestimos.senha}        ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Antecipação de Saque Aniversário" com swipe lateral
    E clico em "Quero saber mais" com swipe lateral para a esquerda
    Então a Duda me redireciona para a URL    ${emprestimos.url.antecipacao_saque_aniversario}

CT40 - Validar O assunto "Financiamento" deve levar para o menu de empréstimos
    [Tags]     CT-040   SZERO-1228    vinicius.franca
    Dado que realizei uma pesquisa na duda                    ${emprestimos.cpf37}      ${emprestimos.senha}        ${financiamento.pesquisar_financiamento}
    Então visualizo a FAQ                                     ${financiamento.mensagem.faq}  
    E visualizo a lista de opções                             @{FINANCIAMENTO_LISTA_1}    

CT41 - Validar Empréstimo consignado - Hint - Fechar
    [Tags]     CT-021   SZERO-1971    vinicius.franca
    Dado que realizei uma pesquisa na duda       ${emprestimos.cpf38}      ${emprestimos.senha}       ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Empréstimo Consignado"
    E clico no hint ao lado da FAQ
    E clico no 'X' no canto superior direito       
    Então visualizo que o Hint fechou
    E visualizo novamente a FAQ que informa sobre o Empréstimo Consignado BMG e suas vantagens        ${cartao_consignado.mensagem.faq_emprestimo_vantagens}

CT42 - Validar a FAQ Conhecer Vantagens no menu Cartão Benefício
    [Tags]     CT-042   SZERO-812    vinicius.franca
    Dado que realizei uma pesquisa na duda                     ${emprestimos.cpf42}      ${emprestimos.senha}        ${cartao_consignado.pesquisar_cartao_beneficio}
    Quando clico em "Conhecer vantagens"
    Então visualizo a FAQ                                      ${mensagem.faq_beneficios}

CT43 - Validar exibição do faq de empréstimo consignado
    [Tags]     CT-043   SZERO-1968    bruno.hsilva
        Dado que realizei uma pesquisa na duda       ${emprestimos.cpf_ct43}      ${emprestimos.senha}       ${emprestimos.pesquisar_emprestimos}
        Quando clico em "Empréstimo consignado"
        Então visualizo a FAQ                                      ${mensagem.faq_emprestimos_consignado}