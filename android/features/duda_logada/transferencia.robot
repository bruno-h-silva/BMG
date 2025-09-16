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
    [Tags]     CT-001   SZERO-88    daniel.arruda   
    Dado que realizei uma pesquisa na duda                    ${transferencia.cpf_ct01}    ${transferencia.senha}    ${transferencia.pesquisar_transferencia}
    Quando clico na opção "Transferir via TED" Button                             
    E seleciono para prosseguir com a operação
    Então sou redirecionado para a tela                       ${mensagem.tela_transferencia}

CT02 - Validar fazer transferência via TED - Agora não
    [Tags]     CT-002   SZERO-92    daniel.arruda   
    Dado que realizei uma pesquisa na duda                    ${transferencia.cpf_ct02}    ${transferencia.senha}    ${transferencia.pesquisar_transferencia}
    Quando clico na opção "Transferir via TED" Button
    E seleciono a opção "Agora não"
    Então devo visualizar a mensagem                          ${mensagem.duda_despedida}

CT03 - Validar fazer transferência via TED - Finalizar
    [Tags]     CT-003   SZERO-95    daniel.arruda   
    Dado que realizei uma pesquisa na duda                    ${transferencia.cpf_ct03}    ${transferencia.senha}    ${transferencia.pesquisar_transferencia}
    Quando clico em Finalizar
    Então devo visualizar a mensagem                          ${mensagem.duda_despedida}

CT04 - Validar fazer transferência via PIX - Agora não
    [Tags]     CT-004   SZERO-93    daniel.arruda   
    Dado que realizei uma pesquisa na duda                    ${transferencia.cpf_ct04}    ${transferencia.senha}    ${transferencia.pesquisar_transferencia}
    Quando clico na opção "Transferir via PIX" Button                                   
    E seleciono a opção "Agora não"
    Então devo visualizar a mensagem                          ${mensagem.duda_despedida}

CT05 - Validar fazer transferência via PIX
    [Tags]     CT-005   SZERO-94    daniel.arruda   
    Dado que realizei uma pesquisa na duda                    ${transferencia.cpf_ct05}    ${transferencia.senha}    ${transferencia.pesquisar_transferencia}
    Quando clico na opção "Transferir via PIX" Button
    E seleciono para prosseguir com a operação
    Então devo visualizar a mensagem                          ${mensagem.tela_pix_contatos}