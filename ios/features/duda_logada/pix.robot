*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${pix}              ${duda.pix}
${mensagem}         ${pix.mensagem}

*** Test Cases ***
CT01 - Validar faq PIX
    [Tags]     CT-001    SZERO-1407  daniel.arruda
    Dado que realizei uma pesquisa na duda                  ${pix.cpf}      ${pix.senha}     ${pix.pesquisar_pix}
    Então visualizo a mensagem                              ${mensagem.faq_pix}

CT02 - Validar faq preciso de ajuda PIX
    [Tags]     CT-002    SZERO-1417   daniel.arruda
    Dado que realizei uma pesquisa na duda                  ${pix.cpf}      ${pix.senha}     ${pix.pesquisar_pix}
    Quando clico em "Preciso de Ajuda"
    Então visualizo a mensagem                              ${mensagem.fez_ou_recebeu_pix}

CT03 - Validar copia e cola PIX
    [Tags]     CT-003    SZERO-1409   daniel.arruda
    Dado que realizei uma pesquisa na duda                  ${pix.cpf}      ${pix.senha}     ${pix.pesquisar_pix}
    Quando clico em "Pix copia e cola"
    E clico em "Copia e Cola" de pix
    Então devo visualizar a mensagem                      ${mensagem.tela_pix_contatos}

CT04 - Validar copia e cola PIX - Agora não
    [Tags]     CT-004    SZERO-1410   daniel.arruda
    Dado que realizei uma pesquisa na duda                  ${pix.cpf}      ${pix.senha}     ${pix.pesquisar_pix}
    Quando clico em "Pix copia e cola"
    E clico em "Agora não" de pix
    Então devo visualizar a mensagem                      ${mensagem.duda_despedida}

CT05 - Validar Pagar Pix com QR Code - Agora não
    [Tags]     CT-005    SZERO-1408   daniel.arruda
    Dado que realizei uma pesquisa na duda                  ${pix.cpf}      ${pix.senha}     ${pix.pesquisar_pix}
    Quando clico em "Pagar com QR Code"
    E clico em "Agora não" de pix
    Então devo visualizar a mensagem                      ${mensagem.duda_despedida}

CT06 - Validar compartilhar chave PIX
    [Tags]     CT-006    SZERO-1411   daniel.arruda
    Dado que realizei uma pesquisa na duda                  ${pix.cpf}      ${pix.senha}     ${pix.pesquisar_pix}
    Quando clico em "Compartilhar chave Pix"
    E clico em "Compartilhar chave Pix" de pix
    Então devo visualizar a mensagem                      ${mensagem.tela_pix_contatos}

CT07 - Validar compartilhar chave PIX - Agora não
    [Tags]     CT-007    SZERO-1412   daniel.arruda
    Dado que realizei uma pesquisa na duda                  ${pix.cpf}      ${pix.senha}     ${pix.pesquisar_pix}
    Quando clico em "Compartilhar chave Pix"
    E clico em "Agora não" de pix
    Então devo visualizar a mensagem                      ${mensagem.duda_despedida}

CT08 - Validar PIX saque e PIX troco
    [Tags]     CT-008    SZERO-1413   daniel.arruda
    Dado que realizei uma pesquisa na duda                  ${pix.cpf}      ${pix.senha}     ${pix.pesquisar_pix}
    Quando clico em "Pix Saque e Pix Troco"
    E clico em "Fazer Pix Saque e Troco" de pix
    Então devo visualizar a mensagem                      ${mensagem.tela_pix_contatos}

CT09 - Validar PIX saque e PIX troco - Agora não
    [Tags]     CT-009    SZERO-1414   daniel.arruda
    Dado que realizei uma pesquisa na duda                  ${pix.cpf}      ${pix.senha}     ${pix.pesquisar_pix}
    Quando clico em "Pix Saque e Pix Troco"
    E clico em "Agora não" de pix
    Então devo visualizar a mensagem                      ${mensagem.duda_despedida}

CT10 - Validar faq cancelar agendamento PIX
    [Tags]     CT-010    SZERO-1415   daniel.arruda
    Dado que realizei uma pesquisa na duda                  ${pix.cpf}      ${pix.senha}     ${pix.pesquisar_pix}
    Quando clico em "Cancelar agendamento Pix"
    Então devo visualizar a mensagem                      ${mensagem.cancelamento_pix}

CT11 - Validar cancelar agendamento PIX - cancelar
    [Tags]     CT-011    SZERO-1416   daniel.arruda
    Dado que realizei uma pesquisa na duda                  ${pix.cpf}      ${pix.senha}     ${pix.pesquisar_pix}
    Quando clico em "Cancelar agendamento Pix"
    E clico em "Cancelar agendamento" de pix
    Então deve ser direcionado para tela de extrato

# CT12 - Validar atendimento por Whatsapp PIX
#     [Tags]     CT-012    SZERO-1418   daniel.arruda
#     Dado que realizei uma pesquisa na duda                  ${pix.cpf}      ${pix.senha}     ${pix.pesquisar_pix}
#     Quando clico em "Preciso de Ajuda"
#     E clico na opção "Falar com o Bmg" da lista
#     E clico na opção "Atendimento por Whatsapp" da lista
#     Então sou redirecionado a Transbordo Humano da Duda Logada         ${mensagem.whatsapp}

# CT13 - Validar faq falar com o BMG PIX
#     [Tags]     CT-013    SZERO-1419   daniel.arruda
#     Dado que realizei uma pesquisa na duda                  ${pix.cpf}      ${pix.senha}     ${pix.pesquisar_pix}
#     Quando clico em "Preciso de Ajuda"
#     E clico na opção "Falar com o Bmg" da lista
#     Então devo visualizar a mensagem                      ${mensagem.duda_despedida}

CT14 - Validar faq reclamações PIX
    [Tags]     CT-014    SZERO-1420   daniel.arruda
    Dado que realizei uma pesquisa na duda                  ${pix.cpf}      ${pix.senha}     ${pix.pesquisar_pix}
    Quando clico em "Preciso de Ajuda"
    E clico na opção "Falar com o Bmg" da lista
    E clico na opção "Reclamações" da lista
    Então devo visualizar a mensagem                      ${mensagem.faq_reclamacao}

# CT15 - Validar acessar site do Banco Central PIX
#     [Tags]     CT-015    SZERO-1421   daniel.arruda
#     Dado que realizei uma pesquisa na duda                  ${pix.cpf}      ${pix.senha}     ${pix.pesquisar_pix}
#     Quando clico em "Preciso de Ajuda"
#     E clico na opção "Falar com o Bmg" da lista
#     E clico na opção "Reclamações" da lista
#     E clico na opção "Acessar site do Banco Central" da lista
#     Então sou redirecionado para a url                    ${pix.url_banco}

CT16 - Validar faq falar com o BMG PIX
    [Tags]     CT-016    SZERO-1422   daniel.arruda
    Dado que realizei uma pesquisa na duda                  ${pix.cpf}      ${pix.senha}     ${pix.pesquisar_pix}
    Quando clico em "Preciso de Ajuda"
    E clico na opção "Menu Pix" da lista
    Então sou redirecionado para a tela                   ${pix.menu_inicial_duda}

CT17 - Validar gerenciar chaves PIX agora não
    [Tags]     CT-017    SZERO-1430    vinicius.franca
    Dado que realizei uma pesquisa na duda                               ${pix.cpf17}    ${pix.senha}    ${pix.pesquisar_pix}
    Quando clico em "Gerenciar chaves Pix"
    E seleciono a opção de "Agora não"                                   ${mensagem.txt_agora_nao}
    Então devo visualizar a mensagem                                     ${mensagem.duda_despedida}

CT18 - Validar receber PIX agora não
    [Tags]     CT-018    SZERO-1434    vinicius.franca
    Dado que realizei uma pesquisa na duda                               ${pix.cpf18}    ${pix.senha}    ${pix.pesquisar_pix}
    Quando clico em "Receber Pix"
    E seleciono a opção de "Agora não"                                   ${mensagem.txt_agora_nao}
    Então devo visualizar a mensagem                                     ${mensagem.duda_despedida}

CT19 - Validar cadastrar contato PIX
    [Tags]     CT-019    SZERO-1540    vinicius.franca
    Dado que realizei uma pesquisa na duda                               ${pix.cpf19}    ${pix.senha}    ${pix.pesquisar_pix}
    Quando clico em "Cadastrar contato Pix"
    Então sou redirecionado para a funcionalidade de Meus Contatos PIX

CT20 - Validar texto hint pix
    [Tags]     CT-020   SZERO-1424   vinicius.franca
    Dado que realizei uma pesquisa na duda sem swipe           ${pix.cpf20}    ${pix.senha}    ${pix.pesquisar_pix}
    E clico no hint ao lado da FAQ
    Então visualizo um FAQ                   		  	       ${mensagem.hint_pix}

CT21 - Validar ver minhas chaves PIX
    [Tags]     CT-021    SZERO-1429    vinicius.franca
    Dado que realizei uma pesquisa na duda sem swipe           ${pix.cpf21}    ${pix.senha}    ${pix.pesquisar_pix}
    Quando clico em "Gerenciar chaves Pix"
    Então o app redireciona a tela Minhas chaves

CT22 - Validar ver minhas chaves PIX
    [Tags]     CT-022    SZERO-1425    bruno.hsilva
    Dado que realizei uma pesquisa na duda sem swipe                               ${pix.cpf_ct22}    ${pix.senha}    ${pix.pesquisar_pix}
    Quando clico no botão "Cadastrar chave"
    E clico no botão do card "Cadastrar chave"
    Então sou redirecionado para a funcionalidade de “Cadastrar chave PIX”

CT23 - Validar cadastrar chave PIX agora não
    [Tags]     CT-023    SZERO-1427    bruno.hsilva
    Dado que realizei uma pesquisa na duda sem swipe                                ${pix.cpf_ct23}    ${pix.senha}    ${pix.pesquisar_pix}
    Quando clico em "Cadastrar chave"
    E seleciono a opção "Agora não"
    Então vejo a mensagem de despedida da Duda: "Tudo bem! Se precisar, é só chamar!"    ${mensagem.duda_despedida}
    E visualizo o botão "Falar com a Duda"

CT24 - Validar ajustar limite PIX
    [Tags]     CT-024    SZERO-1428    bruno.hsilva
    Dado que realizei uma pesquisa na duda sem swipe                                ${pix.cpf_ct24}    ${pix.senha}    ${pix.pesquisar_pix}
    Quando clico em "Ajustar limite Pix"
    Então devo visualizar a mensagem                                     ${mensagem.tela_meus_limites_pix}

CT25 - Validar enviar PIX agora não
    [Tags]     CT-025    SZERO-1432    bruno.hsilva
    Dado que realizei uma pesquisa na duda sem swipe                                ${pix.cpf_ct25}    ${pix.senha}    ${pix.pesquisar_pix}
    Quando clico em "Enviar Pix"
    E seleciono a opção "Agora não"
    Então vejo a mensagem de despedida da Duda: "Tudo bem! Se precisar, é só chamar!"    ${mensagem.duda_despedida}
    E visualizo o botão "Falar com a Duda"

CT27 - Validar redirecionamento enviar PIX
    [Tags]     CT-027    SZERO-1431    bruno.hsilva
    Dado que realizei uma pesquisa na duda sem swipe                                ${pix.cpf_ct27}    ${pix.senha}    ${pix.pesquisar_pix}
    Quando clico em "Enviar Pix"
    E clico e no botão "Enviar PIX"
    Então sou redirecionado para a Home de PIX

CT28 - Validar redirecionamento receber PIX
    [Tags]     CT-028    SZERO-1433    bruno.hsilva
    Dado que realizei uma pesquisa na duda sem swipe                                ${pix.cpf_ct28}    ${pix.senha}    ${pix.pesquisar_pix}
    Quando clico em "Receber Pix"
    E clico em "Receber PIX"
    Então sou redirecionado para a Home de PIX