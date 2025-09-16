*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App
Test Teardown     Close App

*** Variables ***
# massa cenários positivos
${recarga}                  ${duda.recarga}
${mensagem}                 ${duda.recarga.mensagem}
${tela_inicial_recarga}     ${duda.recarga.mensagem.tela_walkthrough_recarga}

*** Test Cases ***
CT01 - Validar redirecionamento para a funcionalidade de recarga
    [Tags]     CT-001    SZERO-343    thales_pavao duda_logada
    Dado que realizei uma pesquisa na duda                               ${recarga.cpf_ct01}    ${recarga.senha}    ${recarga.pesquisar_recarga_celular} 
    Quando clico no botão                                                ${recarga.botao_quero_fazer_uma_recarga} 
    Então sou redirecionado para a tela                                  ${tela_inicial_recarga}

CT02 - Validar faq recarga de celular
    [Tags]     CT-002   SZERO-1327   leonardo.mesquita
    Dado que realizei uma pesquisa na duda         	                     ${recarga.cpf_ct02}   ${recarga.senha}    ${recarga.pesquisar_recarga_celular}   	    
    Então visualizo um FAQ 	  		   	                                 ${mensagem.faq}
