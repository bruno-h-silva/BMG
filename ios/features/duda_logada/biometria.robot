*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${biometria}                     ${duda.biometria}
${mensagem}                      ${duda.biometria.mensagem}

*** Test Cases ***

CT001 - Validar Biometria finalizar
    [Tags]     CT-001   SZERO-1620   bruno.hsilva
    Dado que realizei uma pesquisa na duda         	       ${biometria.cpf}     ${biometria.senha}    ${biometria.pesquisar}  
    Quando clico em finalizar
    Então devo visualizar a mensagem  		               ${mensagem.finalizacao_duda}
    E visualizo o botão "Falar com a Duda" 

CT002 - Validar faq Biometria
    [Tags]     CT-002   SZERO-1234   bruno.hsilva
    Dado que realizei uma pesquisa na duda         	       ${biometria.cpf}     ${biometria.senha}    ${biometria.pesquisar}  
    Então visualizo um FAQ 			                       ${mensagem.faq}

CT003 - Validar biometria
    [Tags]     CT-003    SZERO-589    bruno.hsilva
    Dado que realizei uma pesquisa na duda                ${biometria.cpf_tela_biometria}      ${biometria.senha}    ${biometria.pesquisar}
    Quando clico em configurar biometria
    Então sou direcionado para tela configurar biometria

CT004 - Validar Biometria voltar ao menu inicial
    [Tags]     CT-004    SZERO-1621    bruno.hsilva
    Dado que realizei uma pesquisa na duda                ${biometria.cpf}      ${biometria.senha}    ${biometria.pesquisar}
    Quando clico em voltar ao menu principal
    Então sou redirecionado para a tela	                  ${biometria.menu_inicial_duda}