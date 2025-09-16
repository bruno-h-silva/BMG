*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${ouvidoria}                    ${duda.ouvidoria}
${mensagem}                 	${duda.ouvidoria.mensagem}

*** Test Cases ***
CT001 - Validar faq ouvidoria
    [Tags]     CT-001   SZERO-1040   leonardo.mesquita
    Dado que realizei uma pesquisa na duda         ${ouvidoria.cpf}     ${ouvidoria.senha}    ${ouvidoria.pesquisar}  	    
    Então visualizo um FAQ 	  		   	           ${mensagem.faq}

