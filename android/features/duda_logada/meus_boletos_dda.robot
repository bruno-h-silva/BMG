*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${meus_boletos_dda}                    ${duda.meus_boletos_dda}
${mensagem}                 	       ${duda.meus_boletos_dda.mensagem}

*** Test Cases ***
CT001 - Validar Cadastrar Meus Boletos - DDA Meus boletos DDA
    [Tags]     CT-001    SZERO-1016    leonardo.mesquita
    Dado que realizei uma pesquisa na duda            ${meus_boletos_dda.cpf_ct01}      ${meus_boletos_dda.senha}   ${meus_boletos_dda.pesquisar}
    Quando clico na opção "Cadastrar meus boletos - DDA" da lista
    Então sou redirecionado para a tela               ${meus_boletos_dda.tela_boleto_dda}

CT002 - Validar FAQ Meus boletos DDA
    [Tags]     CT-002   SZERO-1017   leonardo.mesquita
    Dado que realizei uma pesquisa na duda           ${meus_boletos_dda.cpf_ct02}     ${meus_boletos_dda.senha}    ${meus_boletos_dda.pesquisar}  
    Então visualizo um FAQ  		       	         ${mensagem.faq}