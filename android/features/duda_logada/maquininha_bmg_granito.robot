*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${maquininha_bmg_granito}				    ${duda.maquininha_bmg_granito}
${mensagem}				                    ${duda.maquininha_bmg_granito.mensagem}

*** Test Cases ***
# CT001 - Validar FAQ Maquininha/ Bmg Granito
#     [Tags]     CT-001   SZERO-1100   leonardo.mesquita
#     Dado que realizei uma pesquisa na duda         ${maquininha_bmg_granito.cpf_ct01}     ${maquininha_bmg_granito.senha}    ${maquininha_bmg_granito.pesquisar}
#     Então visualizo um FAQ 			               ${mensagem.faq}

# CT002 - Validar Saber Mais Maquininha/ Bmg Granito
#     [Tags]     CT-002   SZERO-1101   leonardo.mesquita
#     Dado que realizei uma pesquisa na duda         ${maquininha_bmg_granito.cpf_ct02}     ${maquininha_bmg_granito.senha}    ${maquininha_bmg_granito.pesquisar}
#     E seleciono a opcao "Saber mais"   
#     Então sou redirecionado para a url  		   ${maquininha_bmg_granito.url}

CT003 - Validar Atendimento via WhatsApp Maquininha/ Bmg Granito
    [Tags]     CT-003   SZERO-1102   leonardo.mesquita
    Dado que realizei uma pesquisa na duda         ${maquininha_bmg_granito.cpf_ct03}     ${maquininha_bmg_granito.senha}    ${maquininha_bmg_granito.pesquisar}
    E clico em "Atendimento via WhatsApp"	  
    Então sou redirecionado para a url           ${mensagem.url}
