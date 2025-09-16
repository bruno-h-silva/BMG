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
    [Tags]     CT-001   SZERO-186    rafael_marques    duda_logada
    Dado que realizei uma pesquisa na duda       ${emprestimos.cpf_ct01}      ${emprestimos.senha}       ${emprestimos.pesquisar_emprestimos}
    Então visualizo um FAQ                        ${mensagem.faq_emprestimos}

CT02 - Validar exibição faq cartão consignado
    [Tags]     CT-002   SZERO-187    rafael_marques    duda_logada
    Dado que realizei uma pesquisa na duda       ${emprestimos.cpf_ct02}      ${emprestimos.senha}       ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Cartão Consignado"
    Então visualizo um FAQ                        ${cartao_consignado.mensagem.faq} 

CT03 - Validar visualização faq hint cartão consignado
    [Tags]     CT-003   SZERO-188    rafael_marques    duda_logada
    Dado que realizei uma pesquisa na duda       ${emprestimos.cpf_ct03}      ${emprestimos.senha}       ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Cartão Consignado"
    E clico no hint ao lado da FAQ
    Então visualizo um FAQ                        ${cartao_consignado.mensagem.hint}

CT04 - Validar fechar hint cartão consignado
    [Tags]     CT-004   SZERO-189    rafael_marques    duda_logada
    Dado que realizei uma pesquisa na duda       ${emprestimos.cpf_ct04}      ${emprestimos.senha}       ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Cartão Consignado"
    E clico no hint ao lado da FAQ
    E clico no 'X' no canto superior direito
    Então não visualizo mais o FAQ                ${cartao_consignado.mensagem.hint}

CT05 - Validar entendi hint cartão consignado
    [Tags]     CT-005   SZERO-190    rafael_marques    duda_logada
    Dado que realizei uma pesquisa na duda       ${emprestimos.cpf_ct05}      ${emprestimos.senha}       ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Cartão Consignado"
    E clico no hint ao lado da FAQ
    E clico no botão 'Entendi' da hint
    Então não visualizo mais o FAQ                ${cartao_consignado.mensagem.hint}

# Comentado até que seja encontrado uma massa que funcione, aparentemente com bug
# CT06 - Validar solicitar meu Bmg Card
#     [Tags]     CT-006   SZERO-191    rafael_marques    duda_logada
#     Dado que realizei uma pesquisa na duda        ${emprestimos.cpf3}      ${emprestimos.senha}       ${emprestimos.pesquisar_emprestimos}
#     Quando clico no botão "Cartão Consignado"
#     E clico em "Solicitar Bmg Card"
#     Então sou redirecionado para a tela           ${cartao_consignado.tela_bmgCard}

# # Comentado até que seja encontrado uma massa que funcione, aparentemente com bug
# CT07 - Validar cartão consignado saiba mais
#     [Tags]     CT-007   SZERO-203    rafael_marques    duda_logada
#     Dado que realizei uma pesquisa na duda       ${emprestimos.cpf3}      ${emprestimos.senha}       ${emprestimos.pesquisar_emprestimos}
#     Quando clico no botão "Cartão Consignado"
#     E clico em "Saiba mais" de empréstimos
#     Então sou redirecionado para a url            ${cartao_consignado.url.saiba_mais_url}

# Comentado até que seja encontrado uma massa que funcione, aparentemente com bug
# CT08 - Validar cartão consignado perguntas frequentes
#     [Tags]     CT-008   SZERO-210    rafael_marques    duda_logada
#     Dado que realizei uma pesquisa na duda       ${emprestimos.cpf3}      ${emprestimos.senha}       ${emprestimos.pesquisar_emprestimos}
#     Quando clico no botão "Cartão Consignado"
#     E clico em "Perguntas frequentes"
#     Então sou redirecionado para a url             ${cartao_consignado.url.perg_freq_url}

# Comentado até que seja encontrado uma massa que funcione, aparentemente com bug
# CT09 - Validar cartão consignado mais sobre o Bmg Card
#     [Tags]     CT-009   SZERO-211    rafael_marques    duda_logada
#     Dado que realizei uma pesquisa na duda       ${emprestimos.cpf3}      ${emprestimos.senha}       ${emprestimos.pesquisar_emprestimos}
#     Quando clico no botão "Cartão Consignado"
#     E clico em "Mais sobre Bmg Card"
#     Então sou redirecionado para a url             ${cartao_consignado.url.mais_sobre_bmg_card_url}

CT10 - Validar exibição do faq de empréstimo consignado 
    [Tags]     CT-010   SZERO-212    rafael_marques    duda_logada
    Dado que realizei uma pesquisa na duda       ${emprestimos.cpf_ct10}      ${emprestimos.senha}       ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Empréstimo Consignado"
    Então visualizo um FAQ                        ${emprestimo_consignado.mensagem.faq}

CT11 - Validar Empréstimo consignado - Hint - Texto
    [Tags]     CT-011   SZERO-213    leonardo.mesquita    duda_logada
    Dado que realizei uma pesquisa na duda       ${emprestimos.cpf_ct11}      ${emprestimos.senha}       ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Empréstimo Consignado"
    E clico no hint ao lado da FAQ
    Então visualizo um FAQ                        ${emprestimo_consignado.mensagem.hint}

CT13 - Validar Empréstimo consignado - Hint - Entendi
    [Tags]     CT-013   SZERO-215    leonardo.mesquita    duda_logada
    Dado que realizei uma pesquisa na duda       ${emprestimos.cpf_ct13}      ${emprestimos.senha}       ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Empréstimo Consignado"
    E clico no hint ao lado da FAQ
    E clico no botão 'Entendi' da hint
    Então visualizo um FAQ                        ${emprestimo_consignado.mensagem.faq}

# Comentado até que seja encontrado uma massa que funcione, aparentemente com bug
# CT15 - Validar redirecionamento saiba mais empréstimo consignado
#     [Tags]     CT-015   SZERO-217    rafael_marques    duda_logada
#     Dado que realizei uma pesquisa na duda         ${emprestimos.cpf3}      ${emprestimos.senha}       ${emprestimos.pesquisar_emprestimos}
#     Quando clico no botão "Empréstimo Consignado"
#     E clico em "Saiba mais" com swipe
#     Então sou redirecionado para a url             ${emprestimo_consignado.url.saiba_mais_url}

# Comentado até que seja encontrado uma massa que funcione, aparentemente com bug
# CT16 - Validar redirecionamento conhecer cartão consignado
#     [Tags]     CT-016   SZERO-218    rafael_marques    duda_logada
#     Dado que realizei uma pesquisa na duda       ${emprestimos.cpf3}      ${emprestimos.senha}       ${emprestimos.pesquisar_emprestimos}
#     Quando clico no botão "Empréstimo Consignado"
#     E clico em "Conhecer cartão consignado"
#     Então sou redirecionado para a url             ${emprestimo_consignado.url.conhecer_cartao_consig_url}

CT17 - Validar o redirecionamento Pedir Cartão Beneficio direto no menu Cartão Benefício
    [Tags]     CT-017   SZERO-817    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda            ${emprestimos.cpf_ct17}      ${emprestimos.senha}        ${cartao_consignado.pesquisar_cartao_beneficio}
    Quando clico em "Pedir Cartão Benefício" de cartao consignado
    Então sou redirecionado para a tela do site "${cartao_consignado.url.pedir_cartao_beneficio}"  

CT18 - Validar o redirecionamento Dúvidas Frequentes no menu Cartão Benefício
    [Tags]     CT-018   SZERO-819    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda            ${emprestimos.cpf_ct18}      ${emprestimos.senha}        ${cartao_consignado.pesquisar_cartao_beneficio}
    Quando clico em "Dúvidas frequentes" de cartao consignado
    Então sou redirecionado para a tela do site "${cartao_consignado.url.duvidas_frequentes}"  

CT19 - Validar o redirecionamento Pedir Cartão Beneficio no menu Cartão Benefício 
    [Tags]     CT-019   SZERO-805    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda            ${emprestimos.cpf_ct19}      ${emprestimos.senha}        ${cartao_consignado.pesquisar_cartao_beneficio}
    Quando clico em "Conhecer vantagens" de cartao consignado
    E clico em "Pedir Cartão Benefício" de cartao consignado 
    Então sou redirecionado para a tela do site "${cartao_consignado.url.pedir_cartao_beneficio}"  

# CT20 - Com massa elegível para produtos consignáveis - Empréstimos - Empréstimo consignado - Contratar Empréstimo consignado
#     [Tags]     CT-020   SZERO-216    vinicius.franca
#     Dado que realizei uma pesquisa na duda                                        ${emprestimos.cpf3}      ${emprestimos.senha}        ${emprestimos.pesquisar_emprestimos}
#     Quando clico no botão "Empréstimo Consignado"
# 	E clico em "Contratar Empréstimo consignado"
#     Então sou redirecionado para a tela da funcionalidade Empréstimo consignado

CT21 - Validar Empréstimo consignado - Hint - Fechar
    [Tags]     CT-021   SZERO-214    eduardo.bazevedo 
    Dado que realizei uma pesquisa na duda       ${emprestimos.cpf_ct21}      ${emprestimos.senha}       ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Empréstimo Consignado"
    E clico no hint ao lado da FAQ
    E clico no 'X' no canto superior direito       
    Então visualizo que o Hint fechou
    E visualizo novamente a FAQ que informa sobre o Empréstimo Consignado BMG e suas vantagens        ${cartao_consignado.mensagem.faq_emprestimo_vantagens}

CT22 - Validar faq portabilidade de crédito
    [Tags]     CT-022   SZERO-1169    leonardo.mesquita
    Dado que realizei uma pesquisa na duda                                        ${emprestimos.cpf_ct22}      ${emprestimos.senha}        ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Portabilidade"
	E clico em "Portabilidade de crédito"
    Então visualizo a FAQ de portabilidade de crédito

CT23 - Validar texto hint portabilidade de crédito
    [Tags]     CT-023   SZERO-1170    daniel.arruda
    Dado que realizei uma pesquisa na duda                                        ${emprestimos.cpf_ct23}      ${emprestimos.senha}        ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Portabilidade"
	E clico em "Portabilidade de crédito"
    E clico no hint ao lado da FAQ
    Então visualizo um FAQ                        ${portabilidade.mensagem.hint}

# CT24 - Validar faq baixar app Meu INSS portabilidade de crédito
#     [Tags]     CT-024   SZERO-1171    daniel.arruda
#     Dado que realizei uma pesquisa na duda                                        ${emprestimos.cpf_ct24}      ${emprestimos.senha}        ${emprestimos.pesquisar_emprestimos}
#     Quando clico no botão "Portabilidade"
#     E clico em "Portabilidade de crédito"
#     E clico em "Baixar app Meu INSS"
#     Então visualizo a FAQ de sistemas operacionais
#     E botões que direcionam para a Google Pay e Apple Store

CT25 - Validar portabilidade do salário
    [Tags]     CT-025   SZERO-1168    leonardo.mesquita
    Dado que realizei uma pesquisa na duda                                        ${emprestimos.cpf_ct25}      ${emprestimos.senha}        ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Portabilidade"
	E clico em "Portabilidade de salário"
    Então sou redirecionado a Transbordo Humano da Duda Logada      ${mensagem.whatsapp}

# CT26 - Validar O assunto "Financiamento" deve levar para o menu de empréstimos
#     [Tags]     CT-026   SZERO-1055    eduardo.bazevedo
#     Dado que realizei uma pesquisa na duda                    ${emprestimos.cpf_ct26}      ${emprestimos.senha}        ${financiamento.pesquisar_financiamento}
#     Então visualizo a FAQ "Financiamento"                     ${financiamento.mensagem.faq}  
#     E visualizo a lista de opções                             @{FINANCIAMENTO_LISTA_1}                    
    
CT27 - Validar faq empréstimo com garantia em empréstimos
    [Tags]     CT-027   SZERO-1943    thiago.campos
    Dado que realizei uma pesquisa na Duda        ${emprestimos.cpf_ct27}      ${emprestimos.senha}        ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Empréstimo com garantia"
    Então visualizo a FAQ    ${mensagem.faq_emprestimo_garantia}

CT28 - Validar hint texto empréstimo com garantia em empréstimos
    [Tags]     CT-028   SZERO-1944    thiago.campos
    Dado que realizei uma pesquisa na Duda        ${emprestimos.cpf_ct28}      ${emprestimos.senha}        ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Empréstimo com garantia"
    E clico no hint ao lado da FAQ
    Então visualizo a FAQ    ${mensagem.faq_emprestimo_garantia_hint}

CT29 - Validar simular empréstimo empréstimo com garantia em empréstimos
    [Tags]     CT-029   SZERO-1945    thiago.campos
    Dado que realizei uma pesquisa na Duda        ${emprestimos.cpf_ct29}      ${emprestimos.senha}        ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Empréstimo com garantia"
    E clico em "Simular empréstimo"
    Então sou redirecionado para a url    ${emprestimos.url.simular_bem}

CT30 - Validar perguntas frequentes empréstimo com garantia em empréstimos
    [Tags]     CT-030   SZERO-1946    thiago.campos
    Dado que realizei uma pesquisa na Duda        ${emprestimos.cpf_ct30}      ${emprestimos.senha}        ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Empréstimo com garantia"
    E clico em "Perguntas frequentes"
    Então sou redirecionado para a url    ${emprestimos.url.perguntas_frequentes}

CT33 - Validar solicitar agora antecipação saque aniversário em empréstimos
    [Tags]     CT-033   SZERO-1954    leonardo.mesquita
    Dado que realizei uma pesquisa na duda                   ${emprestimos.cpf_ct33}      ${emprestimos.senha}         ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Antecipação do Saque Aniversário"
    E clico em "Solicitar agora" de emprestimos       
    Então sou redirecionado para a tela           	         ${mensagem.tela_antecipacao_saque_aniversario}

CT34 - Validar encontrar lojas help antecipação saque aniversário em empréstimos
    [Tags]     CT-034   SZERO-1955    leonardo.mesquita
    Dado que realizei uma pesquisa na duda                    ${emprestimos.cpf_ct34}      ${emprestimos.senha}         ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Antecipação do Saque Aniversário"
    E clico em "Encontrar loja help!" com swipe    
    Então sou redirecionado para a url            	          ${emprestimos.url.url_lojas_help}      

CT35 - Validar redirecionamento solicitar portabilidade do pix em empréstimos
    [Tags]     CT-035   SZERO-1956    leonardo.mesquita
    Dado que realizei uma pesquisa na duda                    ${emprestimos.cpf_ct35}      ${emprestimos.senha}         ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Portabilidade"
    E clico em "Portabilidade do Pix"
    E clico em "Solicitar portabilidade" de emprestimos    
    Então sou redirecionado para a tela            	          ${mensagem.home_pix}     

CT36 - Validar agora não portabilidade do pix em empréstimos
    [Tags]     CT-036   SZERO-1957    leonardo.mesquita
    Dado que realizei uma pesquisa na duda                    ${emprestimos.cpf_ct36}      ${emprestimos.senha}         ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Portabilidade"
    E clico em "Portabilidade do Pix"
    E clico em "Agora não" de emprestimos    
    Então vejo a mensagem de despedida da Duda: "Tudo bem! Se precisar, é só chamar!"    ${mensagem.duda_despedida}

CT37 - Validar redirecionamento pedir empréstimo pessoal em empréstimos
    [Tags]     CT-037   SZERO-1958    leonardo.mesquita
    Dado que realizei uma pesquisa na duda                    ${emprestimos.cpf_ct37}      ${emprestimos.senha}         ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Empréstimo Pessoal"
    E clico em "Pedir Empréstimo Pessoal" da lista com swipe
    Então sou redirecionado para a tela            	          ${mensagem.tela_emprestimo_pessoal}     

CT38 - Validar faq refinanciamento
    [Tags]     CT-038   SZERO-1165    vinicius.franca
    Dado que realizei uma pesquisa na Duda        ${emprestimos.cpf_ct38}      ${emprestimos.senha}        ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Refinanciamento"
    Então visualizo a FAQ                         ${mensagem.faq_refinanciamento}

CT39 - Validar texto hint refinanciamento
    [Tags]     CT-039   SZERO-1166    vinicius.franca
    Dado que realizei uma pesquisa na Duda        ${emprestimos.cpf_ct39}      ${emprestimos.senha}        ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Refinanciamento"
    E clico no hint ao lado da FAQ
    Então visualizo a FAQ                         ${mensagem.faq_hint_refinanciamento}

CT40 - Validar buscar uma loja help refinanciamento
    [Tags]     CT-040   SZERO-1167    vinicius.franca
    Dado que realizei uma pesquisa na Duda            ${emprestimos.cpf_ct40}      ${emprestimos.senha}        ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Refinanciamento"
    E clico em "Buscar uma loja help!"
    Então sou redirecionado para a url                ${emprestimos.url.refinanciamento_loja_help}

CT41 - Validar faq empréstimo pessoal em empréstimos
    [Tags]     CT-041   SZERO-1939    thiago.campos
    Dado que realizei uma pesquisa na Duda        ${emprestimos.cpf_ct41}      ${emprestimos.senha}        ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Empréstimo Pessoal"
    Então visualizo a FAQ    ${mensagem.faq_emprestimo_pessoal}

CT42 - Validar dúvidas frequentes empréstimo pessoal em empréstimos
    [Tags]     CT-042   SZERO-1942    thiago.campos
    Dado que realizei uma pesquisa na Duda        ${emprestimos.cpf_ct42}      ${emprestimos.senha}        ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Empréstimo Pessoal"
    E clico em "Dúvidas frequentes" da lista com swipe
    Então sou redirecionado para a url    ${emprestimos.url.duvida_emprestimo_pessoal}

CT43 - Validar faq consultar contratos em empréstimos
    [Tags]     CT-043   SZERO-1949    thiago.campos
    Dado que realizei uma pesquisa na Duda        ${emprestimos.cpf_ct43}      ${emprestimos.senha}        ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Consultar contratos"
    Então visualizo a FAQ    ${mensagem.faq_consultar_contratos}

CT44 - Validar buscar contratos consultar contratos em empréstimos
    [Tags]     CT-044   SZERO-1950    thiago.campos
    Dado que realizei uma pesquisa na Duda        ${emprestimos.cpf_ct44}      ${emprestimos.senha}        ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Consultar contratos"
    E clico em "Buscar contratos"
    Então sou redirecionado para a url    ${emprestimos.url.consulta_emprestimo}

CT45 - Validar hint texto antecipação saque aniversário em empréstimos
    [Tags]     CT-045   SZERO-1951    thiago.campos
    Dado que realizei uma pesquisa na Duda        ${emprestimos.cpf_ct45}      ${emprestimos.senha}        ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Antecipação do Saque Aniversário"
    E clico no hint ao lado da FAQ
    Então visualizo a FAQ    ${mensagem.faq_saque_aniversario_hint}

CT46 - Validar faq antecipação saque aniversário em empréstimos
    [Tags]     CT-046   SZERO-1952    thiago.campos
    Dado que realizei uma pesquisa na Duda        ${emprestimos.cpf_ct46}      ${emprestimos.senha}        ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Antecipação do Saque Aniversário"
    Então visualizo a FAQ    ${mensagem.faq_saque_aniversario}

CT47 - Validar quero saber mais antecipação saque aniversário em empréstimos
    [Tags]     CT-047   SZERO-1953    thiago.campos
    Dado que realizei uma pesquisa na Duda        ${emprestimos.cpf_ct47}      ${emprestimos.senha}        ${emprestimos.pesquisar_emprestimos}
    Quando clico no botão "Antecipação do Saque Aniversário"
    E clico em "Quero saber mais"
    Então sou redirecionado para a url    ${emprestimos.url.antecipacao_saque_aniversario}