*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${respeita_as_minas}                    ${duda.respeita_as_minas}
${mensagem}                 	        ${duda.respeita_as_minas.mensagem}

*** Test Cases ***

CT001 - Validar faq respeita as minas
    [Tags]     CT-001   SZERO-989   leonardo.mesquita
    Dado que realizei uma pesquisa na duda         ${respeita_as_minas.cpf_ct01}     ${respeita_as_minas.senha}    ${respeita_as_minas.pesquisa}  
    Então visualizo um FAQ 			               ${mensagem.faq}

CT002 - Validar loja do timão
    [Tags]     CT-002   SZERO-991   leonardo.mesquita
    Dado que realizei uma pesquisa na duda         ${respeita_as_minas.cpf_ct02}     ${respeita_as_minas.senha}    ${respeita_as_minas.pesquisa}  
    Quando clico no botão                          ${respeita_as_minas.loja_timao}
    Então sou redirecionado para a url             ${respeita_as_minas.url}

CT003 - Validar campanha não é não
    [Tags]     CT-003   SZERO-990   leonardo.mesquita
    Dado que realizei uma pesquisa na duda         ${respeita_as_minas.cpf_ct03}     ${respeita_as_minas.senha}    ${respeita_as_minas.pesquisa}
    Quando clico no botão                          ${respeita_as_minas.campanha_nao_e_nao}  
    Então sou redirecionado para o vídeo no canal do Youtube da Corinthians TV de título "Não é não #RespeitaAsMinas"
