*** Settings ***
Resource    ../resources/base.robot

*** Variables ***
${PAGAR_BTN_DIVIDIR_CONTAS}                            xpath=//android.widget.Button[@content-desc="Dividir contas"]
${PAGAR_BTN_DIVIDIR_CONTAS_MENU_LAT}                   xpath=//android.view.View[@content-desc="Dividir conta"]
${DIVIDE_CONTA_BTN_NOVA_CONTA}                         xpath=//android.widget.Button[@content-desc="Dividir nova conta"]
${DIVIDE_CONTA_BTN_PAGOS}                              xpath=//android.view.View[contains(@content-desc,'Guia 2')]
${DIVIDE_CONTA_VER_DETALHES}                           xpath=(//android.view.View[@content-desc="Ver detalhes"])[1]
${DIVIDE_CONTA_COMPARTILHAR_DIVISAO}                   xpath=//android.view.View[@content-desc="Compartilhar divisão"]
${DIVIDE_CONTA_PARTICIPAR_DIVISAO}                     xpath=//android.widget.Switch[@content-desc="Vou participar da divisão"] 
${DIVIDE_CONTA_VIEW_ESCOLHER_VALORES}                  xpath=//android.view.View[contains(@content-desc,'Ex: R$ 80,00 / R$ 20,00')]
${DIVIDE_CONTA_POR_PERCENTUAL_IGUAIL}                  xpath=//android.view.View[contains(@content-desc,'Ex: 50% / 50%')]
${DIVIDE_CONTA_POR_PERCENTUAL_DESIGUAIL}               xpath=//android.view.View[contains(@content-desc,'Ex: 45% / 55%')]
${DIVIDE_CONTA_NOME_CONTA}                             xpath=//android.view.View/android.view.View/android.view.View/android.view.View/android.view.View/android.view.View[2]/android.view.View/android.widget.EditText
${DIVIDE_CONTA_BTN_PROXIMO}                            xpath=//android.widget.Button[@content-desc="Próximo"]
${DIVIDE_CONTA_INSERIR_VALOR}                          xpath=//android.widget.EditText[@text='R$ 0,00']
${DIVIDE_CONTA_INSERIR_VALOR_EXCEDENTE1}                xpath=//android.widget.EditText[@text='R$ 50,00']
#${DIVIDE_CONTA_INSERIR_VALOR_EXCEDENTE2}                xpath=//android.widget.EditText[@text='R$ 40,00']
${DIVIDIR_CONTA_EDITAR_DADOS}                          xpath=//android.widget.Button[@content-desc="Editar conta"]  
${DIVIDIR_CONTA_BTN_EDITAR_VALOR}                      xpath=(//android.widget.Button[@content-desc="Editar"])
${DIVIDIR_CONTA_BTN_EDITAR_VALOR_1}                    xpath=(//android.widget.Button[@content-desc="Editar"])[1]
${DIVIDIR_CONTA_BTN_EDITAR_VALOR_2}                    xpath=(//android.widget.Button[@content-desc="Editar"])[2]
${DIVIDIR_CONTA_BTN_ALTERAR_VALOR}                     xpath=//android.widget.Button[@content-desc="Alterar valor"]
${DIVIDIR_CONTA_BTN_PROXIMO}                           xpath=//android.widget.Button[@content-desc="Próximo"]
${DIVIDIR_CONTA_BTN_SALVAR}                            xpath=(//android.widget.Button[@content-desc="Salvar"])
${TXT_EDITAR_CONTA}                                    xpath=//android.view.View[@content-desc="Editar conta"]
${DIVIDE_CONTA_TECLA_0}                                xpath=//android.widget.FrameLayout[@content-desc="0"]/android.widget.TextView             
${DIVIDE_CONTA_TECLA_1}                                xpath=//android.widget.FrameLayout[@content-desc="1"]/android.widget.TextView
${DIVIDE_CONTA_TECLA_5}                                xpath=//android.widget.FrameLayout[@content-desc="5"]/android.widget.TextView
${DIVIDE_CONTA_FECHAR_TECLADO}                         xpath=//android.widget.ImageView[@content-desc="Voltar"]
${DIVIDE_CONTA_ESCOLHER_PESSOAS}                       xpath=//android.widget.Button[@content-desc="Escolher pessoas"]
${DIVIDE_CONTA_VIEW_CONTATO_1}                         xpath=//android.view.View/android.view.View/android.view.View/android.view.View/android.view.View/android.view.View[2]/android.view.View/android.view.View[1]
${DIVIDE_CONTA_VIEW_CONTATO_2}                         xpath=//android.view.View/android.view.View/android.view.View/android.view.View/android.view.View/android.view.View[3]/android.view.View/android.view.View[2]
${DIVIDE_CONTA_VIEW_CONTATO_3}                         xpath=//android.view.View/android.view.View/android.view.View/android.view.View/android.view.View/android.view.View[3]/android.view.View/android.view.View[3]
${DIVIDE_CONTA_ADICIONAR_CONTATOS}                     xpath=//android.widget.Button[contains(@content-desc,'Adicionar na divisão')]
${DIVIDE_CONTA_ADICIONAR_NA_DIVISAO}                   xpath=//android.widget.Button[@content-desc="Adicionar contatos"]
${DIVIDE_CONTA_VIEW_VALOR_CONTATO}                     xpath=//android.view.View/android.view.View[2]/android.view.View/android.widget.EditText 
${DIVIDE_CONTA_VIEW_PROXIMO_MES}                       xpath=//android.view.View[@content-desc="Próximo mês"]
${DIVIDE_CONTA_VIEW_CALENDARIO_DIA_20}                 xpath=//android.view.View/android.view.View/android.view.View/android.view.View/android.view.View/android.view.View[12]/android.view.View/android.view.View/android.view.View[20]
${DIVIDE_CONTA_BTN_CONFIRMAR_DATA}                     xpath=//android.widget.Button[@content-desc="Confirmar data"]
${DIVIDE_CONTA_BTN_CONFIRMAR_DIVISAO}                  xpath=(//android.widget.Button[@content-desc="Confirmar a divisão da conta"])
${DIVIDE_CONTA_VIEW_DETALHES_DIVISAO}                  xpath=//android.view.View[@content-desc="Detalhes da divisão"]
${BTN_PAGAR_TELA_INICIAL}                              xpath=//android.widget.Button[@content-desc="Pagar"]
${INPUT_NOME_CONTA}                                    xpath=//android.widget.EditText[@text='']
${BTN_POR_VALORES}                                     xpath=//android.view.View[starts-with(@content-desc, "Por valores")]
${CONTATO_SELECIONADO}                                 xpath=//android.view.View/android.view.View/android.view.View[2]/android.view.View/android.view.View[1]
${CONTATO_SELECIONADO_2}                               xpath=//android.view.View/android.view.View/android.view.View[3]/android.view.View/android.view.View[2]
${ACRESCENTAR_SELECIONADO}                             xpath=//android.view.View[2]/android.view.View/android.view.View[2]
${CONTATO_TELA_DIVISAO_3}                              xpath=//android.widget.ScrollView/android.view.View[9]
${TXT_DIVIDIR_CONTA_VALOR_MAIOR_ERRO}                  xpath=//android.view.View[starts-with(@content-desc,"Os valores registrados somam uma quantia")]
${DIVIDE_CONTA_VIEW_DATA_PGTO}                         xpath=//android.widget.FrameLayout/android.widget.FrameLayout/android.view.View/android.view.View/android.view.View/android.view.View/android.view.View/android.view.View[14]
${BTN_PARTICIPAR_DIVISAO}                              xpath=//android.widget.Switch[@content-desc="Vou participar da divisão"]
${TXT_USUARIO}                                         xpath=//android.view.View[@content-desc="Jose Silva Lima"]
${TXT_CONTA_ATRASADA}                                  xpath=//android.view.View[@content-desc="ATRASADO"]
${BTN_VER_DETALHES}                                    xpath=//android.view.View[@content-desc="Ver detalhes"]
${BTN_EDITAR}                                          xpath=//android.widget.Button[@content-desc="Editar"]
${EDITAR_NOME_CONTA}                                   xpath=//android.widget.Button[@text='conta ']
${EDITAR_VALOR_CONTA}                                  xpath=//android.widget.Button[@text='R$ 50,00']
${EDITAR_DATA_PAGAMENTO}                               xpath=//android.view.View[@content-desc="Acessar"]
${BTN_CALENDARIO_PROXIMO_MES}                          xpath=//android.view.View[@content-desc="Próximo mês"]
${DIA_ESCOLHIDO_PAGAMENTO}                             xpath=//android.view.View[@content-desc="21"]
${BTN_VOLTAR}                                          xpath=//android.widget.Button[@content-desc="Voltar"]
${BTN_NAO_SALVAR}                                      xpath=//android.widget.Button[@content-desc="Não salvar"]
${TXT_DESC_CC_DIVIDR_CONTA_VALOR}                      xpath=//android.view.View[contains(@content-desc,'Valor da conta: R$ 50,00')]
${TXT_DESC_CC_DIVIDR_CONTA_DATA}                       xpath=//android.view.View[contains(@content-desc,'Pagar até 18/09/2023')]
${BTN_MARCAR_COMO_PAGO}                                xpath=//android.widget.Button[@content-desc="Marcar como pago"]
${BTN_MARCAR_COMO_NAO_PAGO}                            xpath=//android.widget.Button[@content-desc="Marcar como não pago"]
${GUIA_PAGOS}                                          xpath=//android.view.View[contains(@content-desc, "Pagos")]
${DIVIDE_CONTA_BTN_ADICIONAR_PESSOAS}                  xpath=//android.widget.Button[@content-desc="Adicionar pessoas"]
${DIVIDE_CONTA_BTN_CONTATO_JA_CADASTRADO}              xpath=//android.widget.Button[contains(@content-desc,'Contato já adicionado')]
${DIVIDE_CONTA_BTN_REMOVER_CONTATO}                    xpath=(//android.widget.Button[@content-desc="Remover"])[1]
${DIVIDE_CONTA_BTN_REMOVER_DA_DIVISAO}                 xpath=//android.widget.Button[@content-desc="Remover da divisão"] 
${DIVIDE_CONTA_BTN_REMOVER_E_REDISTRIBUIR}             xpath=//android.widget.Button[@content-desc="Remover e redistribuir"]
${DIVIDE_CONTA_VIEW_CONTATO_SELECIONADO}               xpath=//android.view.ViewGroup/android.widget.FrameLayout/android.widget.FrameLayout/android.view.View/android.view.View/android.view.View/android.view.View/android.view.View/android.view.View[3]/android.view.View/android.view.View[1]
${BTN_EXCLUIR_CONTA}                                   xpath=//android.widget.Button[@content-desc="Excluir conta"]
${BTN_SIM_PODE_EXCLUIR}                                xpath=//android.widget.Button[@content-desc="Sim, pode excluir"]
${BTN_ENTENDI_QUANTIA_MAIOR}                           xpath=//android.widget.Button[@content-desc="Entendi"]


*** Keywords ***
 
Clicar no botao para adicionar nova conta
    Clicar no botao        ${DIVIDE_CONTA_BTN_NOVA_CONTA}

Adicionar o nome da conta
    [Arguments]        ${nome}
    Clicar no botao        ${DIVIDE_CONTA_NOME_CONTA}   
    Inserir texto          ${DIVIDE_CONTA_NOME_CONTA}           ${nome}
    clicar no botao		   ${DIVIDE_CONTA_BTN_PROXIMO}
	Clicar no botao        ${DIVIDE_CONTA_INSERIR_VALOR}
	Clicar no botao        ${DIVIDE_CONTA_INSERIR_VALOR}

Adicionar o nome da conta2
    [Arguments]        ${nome}
    Clicar no botao        ${DIVIDE_CONTA_NOME_CONTA}   
    Inserir texto          ${DIVIDE_CONTA_NOME_CONTA}           ${nome}
    clicar no botao		   ${DIVIDE_CONTA_BTN_PROXIMO}

Informar o valor total para divisão
    [Arguments]        ${valor}
    Clicar no elemento      ${DIVIDE_CONTA_INSERIR_VALOR} 
    Inserir texto           ${DIVIDE_CONTA_INSERIR_VALOR}     ${valor}
 
Selecionar o tipo "${tipo}"
    IF       '${tipo}' == 'por valores'
                  Clicar no elemento       ${DIVIDE_CONTA_VIEW_ESCOLHER_VALORES}    
    ELSE IF  '${tipo}' == 'por percentual igual'
                  Clicar no elemento       ${DIVIDE_CONTA_POR_PERCENTUAL_IGUAIL}    
    END        
    Swipe para baixo  
 
Marcar para participar da divisão   
    Clicar no botao          ${DIVIDE_CONTA_PARTICIPAR_DIVISAO}        
 
Informar a porcentagem
    [Arguments]             ${porcentagem} 
    Clicar no elemento      ${INPUT_NOME_CONTA}
    Inserir texto           ${INPUT_NOME_CONTA}       ${porcentagem}
    Clicar no botao         ${DIVIDE_CONTA_BTN_PROXIMO}
    sleep   3
 
Inserir valor da divisao
    [Arguments]         ${valor}
    Clicar no botao         ${DIVIDE_CONTA_INSERIR_VALOR}
    Clear Text              ${DIVIDE_CONTA_INSERIR_VALOR}
    Inserir texto           ${INPUT_NOME_CONTA}         ${valor}
	Press Keycode        66
    Clicar no botao         ${DIVIDE_CONTA_BTN_PROXIMO}

Inserir valor da divisao excedente 1
    [Arguments]         ${valor}
    Clicar no botao         ${DIVIDE_CONTA_INSERIR_VALOR_EXCEDENTE1}
    Clear Text              ${DIVIDE_CONTA_INSERIR_VALOR_EXCEDENTE1}
    Inserir texto           ${INPUT_NOME_CONTA}         ${valor}
	Press Keycode        66
    Clicar no botao         ${DIVIDE_CONTA_BTN_PROXIMO}

Inserir valor da divisao excedente 2
    [Arguments]         ${valor}
    Clicar no botao         ${DIVIDE_CONTA_INSERIR_VALOR_EXCEDENTE1}
    Clear Text              ${DIVIDE_CONTA_INSERIR_VALOR_EXCEDENTE1}
    Inserir texto           ${INPUT_NOME_CONTA}         ${valor}
	Press Keycode        66
    Clicar no botao         ${DIVIDE_CONTA_BTN_PROXIMO}

Escolher a data para pagamento
    Clicar no elemento     ${DIVIDE_CONTA_VIEW_PROXIMO_MES} 
    sleep   2
    Clicar no elemento     ${DIVIDE_CONTA_VIEW_CALENDARIO_DIA_20}
    Swipe para baixo
    ${data_pgto_escolher} =    Pegar a data do pagamento 
    Clicar no botao        ${DIVIDE_CONTA_BTN_CONFIRMAR_DATA}
  
Pegar a data do pagamento
    ${data} =    Get Element Attribute          ${DIVIDE_CONTA_VIEW_DATA_PGTO}        content-desc
    Set Global Variable    ${data}
    [Return]    ${data}

Validar valores da divisão   
    [Arguments]      ${valor_total}     ${valor1}    ${valor2}
    sleep  2
    Verificar se o texto está visível             ${valor_total}
    Page Should Contain Element                   xpath=//android.view.View[contains(@content-desc,'${valor1}')][1]
    Page Should Contain Element                   xpath=//android.view.View[contains(@content-desc,'${valor2}')][2]

Validar valores da divisão por porcentagem
    [Arguments]      ${valor1}    ${valor2}
    sleep  2
    Page Should Contain Element                   xpath=//android.view.View[contains(@content-desc,'${valor1}')] 
    Page Should Contain Element                   xpath=//android.view.View[contains(@content-desc,'${valor2}')] 

Validar valores da divisão por três
    [Arguments]      ${valor_total}     ${valor1}    ${valor2}    ${valor3}
    sleep  2
    Verificar se o texto está visível             ${valor_total}
    Page Should Contain Element                   xpath=//android.view.View[contains(@content-desc,'${valor1}')] 
    Page Should Contain Element                   xpath=//android.view.View[contains(@content-desc,'${valor2}')] 
    Page Should Contain Element                   xpath=//android.view.View[contains(@content-desc,'${valor3}')] 

Confirmar a divisão da conta
    Swipe para baixo
    Clicar no botao                          ${DIVIDE_CONTA_BTN_CONFIRMAR_DIVISAO} 

Validar divisão com sucesso
    [Arguments]            ${mensagem}
    Verificar se o texto está visível       ${mensagem}
    Verificar se o texto está visível       ${DIVIDE_CONTA_VIEW_DETALHES_DIVISAO} 