*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${alterar_renda}            ${duda.alterar_renda}
${mensagem}                 ${duda.alterar_renda.mensagem}

*** Test Cases ***

CT01 - Validar faq alterar renda
    [Tags]     CT-001    SZERO-1107    vinicius.franca
    Dado que realizei uma pesquisa na duda                                                    ${alterar_renda.cpf1}           ${alterar_renda.senha}    ${alterar_renda.pesquisa}
    Então visualizo a mensagem                                                                ${mensagem.FAQ}
    E visualizo os botões "Alterar dados cadastrais", "Voltar ao menu inicial" e "Finalizar"

CT002 - Validar alterar renda finalizar
    [Tags]     CT-002    SZERO-1095    vinicius.franca
    Dado que realizei uma pesquisa na duda                ${alterar_renda.cpf2}           ${alterar_renda.senha}    ${alterar_renda.pesquisa}
    Quando clico no botão "Finalizar"
    Então visualizo a mensagem                            ${mensagem.despedida_duda}
    E visualizo o botão "Falar com a Duda"

CT003 - Validar com o Token ativo - Alterar renda - Alterar dados cadastrais
    [Tags]     CT-003   SZERO-1104    vinicius.franca
    Dado que realizei uma pesquisa na duda                        ${alterar_renda.cpf3}           ${alterar_renda.senha}    ${alterar_renda.pesquisa}
    Quando clico na opção "Alterar dados cadastrais"
    Então sou direcionado para a tela de Atualização Cadastral dentro do app Bmg
