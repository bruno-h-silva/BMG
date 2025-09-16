*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App
Test Teardown     Close App

*** Variables ***
# massa cenários positivos
${transferencia}    ${duda.transferencia}
${mensagem}         ${duda.transferencia.mensagem}
 
*** Test Cases ***
CT01 - Validar fazer transferência via TED
    [Tags]     CT-001   SZERO-1379    vinicius.franca   
    Dado que realizei uma pesquisa na duda                    ${transferencia.cpf1}   ${transferencia.senha}    ${transferencia.pesquisar_transferencia}
    Quando clico em "Transferir via TED"
    E clico em "Fazer transferência"
    Então sou redirecionado para a tela                       ${mensagem.tela_transferencia}

CT02 - Validar fazer transferência via TED - Agora não
    [Tags]     CT-002   SZERO-1380    vinicius.franca   
    Dado que realizei uma pesquisa na duda                    ${transferencia.cpf2}    ${transferencia.senha}    ${transferencia.pesquisar_transferencia}
    Quando clico em "Transferir via TED"
    E seleciono a opção "Agora não" da duda
    Então devo visualizar a mensagem                          ${mensagem.duda_despedida}

CT03 - Validar fazer transferência via PIX - Agora não
    [Tags]     CT-003   SZERO-1381    vinicius.franca 
    Dado que realizei uma pesquisa na duda                    ${transferencia.cpf3}    ${transferencia.senha}    ${transferencia.pesquisar_transferencia}
    Quando clico em "Transferir via PIX"
    E seleciono a opção "Agora não" da duda
    Então devo visualizar a mensagem                          ${mensagem.duda_despedida}

CT04 - Validar fazer transferência via PIX
    [Tags]     CT-004   SZERO-1382    vinicius.franca   
    Dado que realizei uma pesquisa na duda                    ${transferencia.cpf4}    ${transferencia.senha}    ${transferencia.pesquisar_transferencia}
    Quando clico em "Transferir via PIX"
    E clico em "Enviar PIX"
    Então devo visualizar a mensagem                          ${mensagem.tela_pix_contatos}