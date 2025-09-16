*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${alterar_renda}            ${duda.alterar_renda}
${mensagem}                 ${duda.alterar_renda.mensagem}

*** Test Cases ***

CT01 - Validar faq alterar renda
    [Tags]     CT-001    SZERO-1237    bruno.hsilva
    Dado que realizei uma pesquisa na duda                                                    ${alterar_renda.cpf}           ${alterar_renda.senha}    ${alterar_renda.pesquisa}
    Então visualizo a mensagem                                                                ${mensagem.FAQ}
    E visualizo os botões "Alterar dados cadastrais", "Voltar ao menu inicial" e "Finalizar"

CT002 - Validar alterar renda finalizar
    [Tags]     CT-002    SZERO-1543    bruno.hsilva
    Dado que realizei uma pesquisa na duda                ${alterar_renda.cpf}           ${alterar_renda.senha}    ${alterar_renda.pesquisa}
    Quando clico no botão "Finalizar"
    Então visualizo a mensagem                            ${mensagem.despedida_duda}
    E visualizo o botão "Falar com a Duda"

CT003 - Validar voltar ao menu inicial
    [Tags]     CT-003   SZERO-1544    bruno.hsilva
    Dado que realizei uma pesquisa na duda                ${alterar_renda.cpf}           ${alterar_renda.senha}    ${alterar_renda.pesquisa}
    Quando clico no botão "Voltar ao menu inicial"
    Então devo visualizar a mensagem                      ${mensagem.menu_inicial_duda}
