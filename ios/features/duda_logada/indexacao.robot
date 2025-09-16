*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${indexacao}				            ${duda.indexacao}
${mensagem}				                ${duda.indexacao.mensagem}

*** Test Cases ***

CT001 - Validar FAQ Indexação
    [Tags]     CT-001   SZERO-1202   bruno.hsilva
    Dado que realizei uma pesquisa na duda         	   ${indexacao.cpf}     ${indexacao.senha}    ${indexacao.pesquisar}  	    
    Então visualizo um FAQ 	  		   	               ${mensagem.faq}
