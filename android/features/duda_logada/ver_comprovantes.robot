*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables *** 
${ver_comprovantes}                  ${duda.ver_comprovantes}
${mensagem}                          ${duda.ver_comprovantes.mensagem}

*** Test Cases ***

CT01 - Validar outra data sem comprovantes em ver comprovantes
    [Tags]    CT-001    SZERO-2002    leonardo.mesquita
    Dado que realizei uma pesquisa na duda    ${ver_comprovantes.cpf}    ${ver_comprovantes.senha}    ${ver_comprovantes.pesquisar}
    Quando clico em "Outra Data" ver comprovantes
    E clico no botão			              ${ver_comprovantes.botao_calendario}
    E seleciono uma data no calendário	      ${ver_comprovantes.data_inicial}
    E clico no botão			              ${ver_comprovantes.botao_calendario}
    E seleciono uma data no calendário	      ${ver_comprovantes.data_final}
    Então devo visualizar a mensagem          ${mensagem.nao_possui_lancamentos}

CT02 - Validar últimos 15 dias com comprovantes em ver comprovantes
    [Tags]    CT-002    SZERO-2003    leonardo.mesquita
    Dado que realizei uma pesquisa na duda    ${ver_comprovantes.cpf_com_comprovantes}    ${ver_comprovantes.senha}    ${ver_comprovantes.pesquisar}
    Quando clico no botão                     ${ver_comprovantes.ultimos_15_dias}
    Então visualizo todos meus comprovantes

CT03 - Validar últimos 30 dias com comprovantes em ver comprovantes
    [Tags]    CT-003    SZERO-2004    leonardo.mesquita
    Dado que realizei uma pesquisa na duda    ${ver_comprovantes.cpf_com_comprovantes}    ${ver_comprovantes.senha}    ${ver_comprovantes.pesquisar}
    Quando clico no botão                     ${ver_comprovantes.ultimos_30_dias}
    Então visualizo todos meus comprovantes

CT04 - Validar cancelar em ver comprovantes
    [Tags]    CT-004    SZERO-1997    bruna.aribeiro
    Dado que realizei uma pesquisa na duda    ${ver_comprovantes.cpf}    ${ver_comprovantes.senha}    ${ver_comprovantes.pesquisar}
    Quando clico no botão "Cancelar"
    Então devo visualizar a mensagem          ${mensagem.busca_cancelada}
    E visualizo o menu inicial da Duda Logada

CT05 - Validar faq sem comprovantes em ver comprovantes
    [Tags]    CT-005    SZERO-1998    bruna.aribeiro
    Dado que realizei uma pesquisa na duda    ${ver_comprovantes.cpf}    ${ver_comprovantes.senha}    ${ver_comprovantes.pesquisar}
    Então devo visualizar a mensagem          ${mensagem.periodo_desejado}

CT06 - Validar últimos 15 dias sem comprovantes em ver comprovantes
    [Tags]    CT-006    SZERO-1999    bruna.aribeiro
    Dado que realizei uma pesquisa na duda    ${ver_comprovantes.cpf}    ${ver_comprovantes.senha}    ${ver_comprovantes.pesquisar}
    Quando clico no botão                     ${ver_comprovantes.ultimos_15_dias}
    Então devo visualizar a mensagem          ${mensagem.nao_possui_comprovantes}

CT07 - Validar últimos 30 dias sem comprovantes em ver comprovantes
    [Tags]    CT-007    SZERO-2000    bruna.aribeiro
    Dado que realizei uma pesquisa na duda    ${ver_comprovantes.cpf}    ${ver_comprovantes.senha}    ${ver_comprovantes.pesquisar}
    Quando clico no botão                     ${ver_comprovantes.ultimos_30_dias}
    Então devo visualizar a mensagem          ${mensagem.nao_possui_comprovantes}

CT08 - Validar compartilhar com comprovantes em ver comprovantes
    [Tags]    CT-008    SZERO-2006    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda    ${ver_comprovantes.cpf_com_comprovantes}    ${ver_comprovantes.senha}    ${ver_comprovantes.pesquisar}
    Quando clico num comprovante 
    E clico em "Compartilhar"
    Então vejo opções para compartilhar nas redes sociais

CT09 - Validar faq com comprovantes em ver comprovantes
    [Tags]    CT-009    SZERO-2001    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda                                ${ver_comprovantes.cpf_com_comprovantes}    ${ver_comprovantes.senha}    ${ver_comprovantes.pesquisar}
    Então visualizo todos meus comprovantes nos últimos 3 dias            ${mensagem.comprovante_3dias}

CT10 - Validar outra data com comprovantes em ver comprovantes
    [Tags]    CT-010    SZERO-2019    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda                                ${ver_comprovantes.cpf_com_comprovantes}    ${ver_comprovantes.senha}    ${ver_comprovantes.pesquisar}
    Quando clico em "Outra Data" ver comprovantes
    E clico no botão			                                          ${ver_comprovantes.botao_calendario}
    E seleciono uma data no calendário	                                  ${ver_comprovantes.data_inicial}
    E clico no botão			                                          ${ver_comprovantes.botao_calendario}
    E seleciono uma data no calendário	                                  ${ver_comprovantes.data_final}
    Então visualizo todos meus comprovantes no período informado          ${mensagem.comprovantes_período}

CT11 - Validar comprovante com comprovantes em ver comprovantes
    [Tags]    CT-011    SZERO-2005    matheus.ciuffi
    Dado que realizei um pagamento pix
    Quando digito "Ver comprovantes"
    Então consulto os comprovantes