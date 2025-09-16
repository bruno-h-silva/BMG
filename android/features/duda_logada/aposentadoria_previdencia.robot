*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${aposentadoria}                     ${duda.aposentadoria}
${mensagem}                          ${duda.aposentadoria.mensagem}

*** Test Cases ***

CT001 - Validar Saber mais sobre portabilidade
    [Tags]     CT-001    SZERO-1057    leonardo.mesquita
    Dado que realizei uma pesquisa na duda                ${aposentadoria.cpf_ct01}      ${aposentadoria.senha}    ${aposentadoria.pesquisar}
    Quando clico no botão                                 ${aposentadoria.saber_mais_sobre_portabildiade}
    Então sou redirecionado para a url 		              ${aposentadoria.url}

CT002 - Validar FAQ Aposentadoria e Previdência
    [Tags]     CT-002    SZERO-1056    leonardo.mesquita
    Dado que realizei uma pesquisa na duda                ${aposentadoria.cpf_ct02}      ${aposentadoria.senha}    ${aposentadoria.pesquisar}
    Então visualizo um FAQ	                              ${mensagem.faq}
