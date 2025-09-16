*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${tag_pedagio}              ${duda.tag_pedagio}
${mensagem}                 ${duda.tag_pedagio.mensagem}

*** Test Cases ***

CT001 - Validar FAQ com PPM ativo
    [Tags]     CT-001    SZERO-1072    vinicius.franca
    Dado que realizei uma pesquisa na duda                                                ${tag_pedagio.cpf}           ${tag_pedagio.senha}    ${tag_pedagio.pesquisa}
    Então visualizo a mensagem                                                            ${mensagem.faq}
    E visualizo os botões "Ver meu extrato", "Voltar ao menu principal" e "Finalizar"

CT002 - Validar Pedágio - Ativar Poupa pra Mim
    [Tags]     CT-002    SZERO-1074    vinicius.franca
    Dado que realizei uma pesquisa na duda                ${tag_pedagio.cpf_poupa}           ${tag_pedagio.senha}    ${tag_pedagio.pesquisa}
    Quando clico na opção "Ativar Poupa pra mim"
    Então visualizo a mensagem                            ${mensagem.poupa} 

CT003 - Validar possui Poupa pra Mim - Pedágio - Ativar Poupa pra Mim
    [Tags]     CT-003    SZERO-1076    vinicius.franca
    Dado que realizei uma pesquisa na duda                                                ${tag_pedagio.cpf3}           ${tag_pedagio.senha}    ${tag_pedagio.pesquisa}
    E clico na opção "Ver meu extrato PPM"
    E sigo para "Ver extrato"
    Então sou direcionado para a tela do Poupa pra Mim

CT004 - Validar faq sem PPM tag pedágio
    [Tags]     CT-004    SZERO-1627    thiago.campos
    Dado que realizei uma pesquisa na duda                ${tag_pedagio.cpf4}    ${tag_pedagio.senha}    ${tag_pedagio.pesquisa}
    Então visualizo a mensagem                            ${mensagem.faq}