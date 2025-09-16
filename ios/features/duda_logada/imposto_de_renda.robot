*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${imposto_de_renda}                ${duda.imposto_de_renda}
${mensagem}                        ${duda.imposto_de_renda.mensagem}

*** Test Cases ***
CT01 - Validar opções com massa que não possui movimentações no ano anterior
    [Tags]     CT-001    SZERO-1264    bruno.hsilva
    Dado que realizei uma pesquisa na duda    ${imposto_de_renda.cpf}    ${imposto_de_renda.senha}    ${imposto_de_renda.pesquisar}
    E clico em "Ver opções"
    Então visualizo o menu Ver opções da Duda Logada

CT02 - Validar faq imposto de renda quando não possui movimentação na conta no ano anterior
    [Tags]     CT-002    SZERO-1267    bruno.hsilva
    Dado que realizei uma pesquisa na duda    ${imposto_de_renda.cpf}    ${imposto_de_renda.senha}    ${imposto_de_renda.pesquisar}
    Então visualizo a mensagem informando que não foram encontrados demonstrativos da conta referente ao ano anterior

CT03 - Validar tabelas do imposto de renda
    [Tags]     CT-003    SZERO-1265    bruno.hsilva
    Dado que realizei uma pesquisa na duda                ${imposto_de_renda.cpf_tabelas}    ${imposto_de_renda.senha}    ${imposto_de_renda.pesquisar}
    Quando clico em tabelas imposto de renda
    Então sou redirecionado para a url                    ${imposto_de_renda.url}

CT04 - Validar cancelar imposto de renda quando possui movimentação na conta no ano anterior
    [Tags]     CT-004    SZERO-1269    bruno.hsilva
    Dado que realizei uma pesquisa na duda                ${imposto_de_renda.cpf_tabelas}    ${imposto_de_renda.senha}    ${imposto_de_renda.pesquisar}
    Quando clico na opção "Cancelar" da lista
    Então devo visualizar a mensagem                      ${mensagem.impressao_cancelada}

CT05 - Validar saiba mais imposto de renda
    [Tags]     CT-005    SZERO-1266    bruno.hsilva
    Dado que realizei uma pesquisa na duda                ${imposto_de_renda.cpf_tabelas}    ${imposto_de_renda.senha}    ${imposto_de_renda.pesquisar}
    Quando clico na opção "Saiba mais" da lista
    Então sou redirecionado para a url                    ${imposto_de_renda.url}

CT06 - Validar faq imposto de renda com massa que possui movimentações no ano anterior
    [Tags]     CT-006    SZERO-1272    bruno.hsilva
    Dado que realizei uma pesquisa na duda                ${imposto_de_renda.cpf_tabelas}    ${imposto_de_renda.senha}    ${imposto_de_renda.pesquisar}
    Então devo visualizar a mensagem                      ${mensagem.emitir_demonstrativo}

CT07 - Validar faq minha conta corrente imposto de renda com movimentação no ano anterior
    [Tags]     CT-007    SZERO-1268    bruno.hsilva
    Dado que realizei uma pesquisa na duda                ${imposto_de_renda.cpf2}    ${imposto_de_renda.senha}    ${imposto_de_renda.pesquisar}
    Quando clico em minha conta
    Então visualizo a mensagem                            ${mensagem.saldo_anual}
    E visualizo o botão "Baixar"

CT08 - Validar baixar minha conta corrente imposto de renda
    [Tags]     CT-008    SZERO-1273    bruno.hsilva
    Dado que realizei uma pesquisa na duda                        ${imposto_de_renda.cpf2}    ${imposto_de_renda.senha}    ${imposto_de_renda.pesquisar}
    Quando clico em minha conta
    E clico no botão "Baixar"
    Então visualizo o documento de Saldo anual da conta corrente