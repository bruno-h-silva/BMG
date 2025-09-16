*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${imposto_de_renda}                ${duda.imposto_de_renda}
${mensagem}                        ${duda.imposto_de_renda.mensagem}

*** Test Cases ***

CT03 - Validar tabelas do imposto de renda
    [Tags]     CT-003    SZERO-1129    vinicius.franca
    Dado que realizei uma pesquisa na duda                ${imposto_de_renda.cpf_ct03}    ${imposto_de_renda.senha}    ${imposto_de_renda.pesquisar}
    Quando clico no botão                                 ${imposto_de_renda.tabelas}
    Então sou redirecionado para a url                    ${imposto_de_renda.url}

CT04 - Validar cancelar imposto de renda quando possui movimentação na conta no ano anterior
    [Tags]     CT-004    SZERO-1133    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda                ${imposto_de_renda.cpf_ct04}    ${imposto_de_renda.senha}    ${imposto_de_renda.pesquisar}
    Quando clico na opção "Cancelar" da lista
    Então devo visualizar a mensagem                      ${mensagem.impressao_cancelada}

CT05 - Validar saiba mais imposto de renda
    [Tags]     CT-005    SZERO-1130    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda                ${imposto_de_renda.cpf_ct05}    ${imposto_de_renda.senha}    ${imposto_de_renda.pesquisar}
    Quando clico na opção "Saiba mais" da lista
    Então sou redirecionado para a url                    ${imposto_de_renda.url_meu_imposto_renda}

CT06 - Validar faq imposto de renda com massa que possui movimentações no ano anterior
    [Tags]     CT-006    SZERO-1270    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda                ${imposto_de_renda.cpf_ct06}    ${imposto_de_renda.senha}    ${imposto_de_renda.pesquisar}
    Então devo visualizar a mensagem                      ${mensagem.emitir_demonstrativo}

CT07 - Validar faq minha conta corrente imposto de renda com movimentação no ano anterior
    [Tags]     CT-007    SZERO-1132    vinicius.franca
    Dado que realizei uma pesquisa na duda                ${imposto_de_renda.cpf_ct07}    ${imposto_de_renda.senha}    ${imposto_de_renda.pesquisar}
    Quando clico no botão                                 ${imposto_de_renda.minha_conta}
    Então visualizo a mensagem                            ${mensagem.saldo_anual}
    E visualizo o botão "Baixar"

CT08 - Validar baixar minha conta corrente imposto de renda
    [Tags]     CT-008    SZERO-1271    leonardo.mesquita
    Dado que realizei uma pesquisa na duda                        ${imposto_de_renda.cpf_ct08}    ${imposto_de_renda.senha}    ${imposto_de_renda.pesquisar}
    Quando clico no botão                                         ${imposto_de_renda.minha_conta}
    E clico no botão "Baixar"
    Então visualizo o documento de Saldo anual da conta corrente