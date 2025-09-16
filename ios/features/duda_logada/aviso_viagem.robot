*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${aviso_viagem}             ${duda.aviso_viagem}
${mensagem}                 ${duda.aviso_viagem.mensagem}

*** Test Cases ***

CT01 - Validar FAQ aviso viagem
    [Tags]     CT-001    SZERO-1151    bruno.hsilva
    Dado que realizei uma pesquisa na duda                ${aviso_viagem.cpf}           ${aviso_viagem.senha}    ${aviso_viagem.pesquisa}
    Então visualizo a mensagem                            ${mensagem.FAQ}
    E visualizo as opções "Menu inicial" e "Finalizar"    ${aviso_viagem.botao_menu}    ${aviso_viagem.botao_finalizar}
