*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App
Test Teardown     Close App

*** Variables ***
${promocao_sextou_times}      ${duda.promocao_sextou_times}
${mensagem}                   ${duda.promocao_sextou_times.mensagem}

*** Test Cases ***
CT001 - Validar texto hint promoção sextou times
    [Tags]     CT-001    SZERO-1322    bruno.hsilva
    Dado que realizei uma pesquisa na duda                      ${promocao_sextou_times.cpf}    ${promocao_sextou_times.senha}    ${promocao_sextou_times.pesquisa} 
    Quando clico no hint
    Então visualizo um FAQ                                      ${mensagem.faq_hint}

CT002 - Validar sextou Corinthians BMG
    [Tags]     CT-002    SZERO-1323    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda                      ${promocao_sextou_times.cpf}    ${promocao_sextou_times.senha}    ${promocao_sextou_times.pesquisa} 
    Quando clico em Promoção sextou times Corinthians
    Então sou redirecionado para a url                          ${promocao_sextou_times.url}

CT003 - Validar sextou Galo BMG
    [Tags]     CT-003    SZERO-1324    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda                      ${promocao_sextou_times.cpf}    ${promocao_sextou_times.senha}    ${promocao_sextou_times.pesquisa} 
    Quando clico em Promoção sextou times Galo
    Então sou redirecionado para a url                          ${promocao_sextou_times.url}

CT004 - Validar sextou Vasco BMG
    [Tags]     CT-004    SZERO-1325    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda                      ${promocao_sextou_times.cpf}    ${promocao_sextou_times.senha}    ${promocao_sextou_times.pesquisa} 
    Quando clico em Promoção sextou times Vasco
    Então sou redirecionado para a url                          ${promocao_sextou_times.url}

CT005 - Validar faq promoção sextou times
    [Tags]     CT-005    SZERO-1321    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda                      ${promocao_sextou_times.cpf}    ${promocao_sextou_times.senha}    ${promocao_sextou_times.pesquisa} 
    Então visualizo um FAQ                                      ${mensagem.faq_sextou}