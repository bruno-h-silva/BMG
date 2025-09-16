*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${biometria}                     ${duda.biometria}
${mensagem}                      ${duda.biometria.mensagem}

*** Test Cases ***

CT001 - Validar Biometria finalizar
    [Tags]     CT-001   SZERO-1078   leonardo.mesquita
    Dado que realizei uma pesquisa na duda         	       ${biometria.cpf}     ${biometria.senha}    ${biometria.pesquisar}  
    Quando clico na opção "Finalizar" da lista    
    Então devo visualizar a mensagem  		               ${mensagem.finalizacao_duda}
    E visualizo o botão "Falar com a Duda" 

CT002 - Validar faq Biometria
    [Tags]     CT-002   SZERO-1085   leonardo.mesquita
    Dado que realizei uma pesquisa na duda         	       ${biometria.cpf2}     ${biometria.senha}    ${biometria.pesquisar}  
    Então visualizo um FAQ 			                       ${mensagem.faq}
    E visualizo os botões "Configurar biometria", "Voltar ao menu principal" e "Finalizar"

CT003 - Validar biometria
    [Tags]     CT-003    SZERO-1075    leonardo.mesquita
    Dado que realizei uma pesquisa na duda                ${biometria.cpf_tela_biometria}      ${biometria.senha}    ${biometria.pesquisar}
    Quando clico na opção "Configurar biometria" da lista
    Então sou redirecionado para a tela	                  ${biometria.tela_biometria}

CT004 - Validar Biometria voltar ao menu inicial
    [Tags]     CT-004    SZERO-1081    leonardo.mesquita
    Dado que realizei uma pesquisa na duda                ${biometria.cpf}      ${biometria.senha}    ${biometria.pesquisar}
    Quando clico na opção "Voltar ao menu principal" da lista
    Então sou redirecionado para a tela	                  ${biometria.menu_inicial_duda}