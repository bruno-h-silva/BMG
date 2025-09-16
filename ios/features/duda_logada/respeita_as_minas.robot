*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${respeita_as_minas}                    ${duda.respeita_as_minas}
${mensagem}                 	        ${duda.respeita_as_minas.mensagem}

*** Test Cases ***

CT001 - Validar faq respeita as minas
    [Tags]     CT-001   SZERO-1347   bruno.hsilva
    Dado que realizei uma pesquisa na duda         ${respeita_as_minas.cpf}     ${respeita_as_minas.senha}    ${respeita_as_minas.pesquisa}  
    Então visualizo um FAQ 			               ${mensagem.faq}

CT002 - Validar loja do timão
    [Tags]     CT-002   SZERO-1349   bruno.hsilva
    Dado que realizei uma pesquisa na duda         ${respeita_as_minas.cpf}     ${respeita_as_minas.senha}    ${respeita_as_minas.pesquisa}  
    Quando clico em loja timao
    Então sou redirecionado para a url             ${respeita_as_minas.url}

CT003 - Validar campanha não é não
    #CENÁRIO NÃO FUNCIONAL
    [Tags]     CT-003   SZERO-1348   bruno.hsilva
    Dado que realizei uma pesquisa na duda         ${respeita_as_minas.cpf}     ${respeita_as_minas.senha}    ${respeita_as_minas.pesquisa}
    Quando clico em campanha nao e nao 
    Então sou redirecionado para o vídeo no canal do Youtube da Corinthians TV de título "Não é não #RespeitaAsMinas"
