*** Settings ***
Resource    ../resources/base.robot

*** Variables ***
${ACESSO_BTN_BOLETOS}                            xpath=//android.widget.Button[@content-desc="Boleto"]
${MEUS_BOLETOS_HOME}                             xpath=//android.widget.Button[@content-desc="Meus Boletos"]
${BOLETOS_BTN_BOLETOSDDA}                        id=Boletos DDA NOVO
${FECHAR_MODAL_BOLETO_GERADO}                    id=br.com.bancobmg.bancodigital.qa:id/fechar_image_view
${BOLETO_SELECT_BMG_EMPRESAS}                    xpath=//androidx.recyclerview.widget.RecyclerView[@resource-id="br.com.bancobmg.bancodigital.qa:id/recyclerViewLoginAccountChoiceFragmentAccounts"]/android.view.ViewGroup[2]
${BOLETOS_BTN_BOLETOSDDA_MENU_LAT}               xpath=//android.widget.Button[@content-desc="Boletos DDA"]
${BOLETO_SELECT_MINHA_CONTA}                     xpath=//android.view.View[@content-desc="Minha Conta"]
${BOLETO_BTN_AJUSTES}                            xpath=//android.widget.Button[@content-desc="Ajustes"]
${BOLETO_SELECT_ATIVA_DESATIVAR_DDA}             xpath=//android.widget.Switch[@content-desc="DDA - Débito Direto Autorizado"]
${BOLETO_BTN_SALVAR_ALTERACOES}                  xpath=//android.widget.Button[@content-desc="Salvar alterações"]
${BOLETO_BTN_CONFIRMA_CANCELAMENTO}              xpath=//android.widget.Button[@content-desc="Confirmar"]
${BOLETO_BTN_VOLTAR_CANCELAMENTO}                xpath=//android.view.View[@content-desc="Voltar"]
${BOLETO_TEXTVIEW_CANCELADO_COM_SUCESSO}         xpath=//android.view.View[@content-desc="Meus Boletos - DDA Desabilitado com sucesso"]
${BOLETO_BTN_OK_ENTENDI}                         xpath=//android.widget.Button[@content-desc="Ok, entendi"]
${BOLETO_BTN_OK_ENTENDI_MAIUSCULO}               id=br.com.bancobmg.bancodigital.qa:id/ok_entendi_button
${BOLETO_BTN_ATIVAR_DDA}                         xpath=//android.widget.Button[@content-desc="Ativar Meus Boletos - DDA"]
${BOLETO_BTN_VER_MEUS_BOLETOS}                   xpath=//android.widget.Button[@content-desc="Ver meus boletos"]
${BOLETO_BANNER_HOME_DDA}                        xpath=//android.view.View[@content-desc="Boletos - DDA"]
${BOLETO_VENCE_AMANHA}                           xpath=//android.view.View[contains(@content-desc,"Vence amanhã")]
${BOLETO_VENCE_HOJE}                             xpath=//android.view.View[contains(@content-desc,"Vence hoje")]
${BOLETO_ESCOLHER_PAGAMENTO}                     xpath=//android.widget.Button[@content-desc="Confirmar pagamento"]
${BOLETO_SALDO_CONTA}                            xpath=//android.view.View[contains(@content-desc,"Saldo da conta")]
${BOLETO_TXT_DIGITE_SENHA}                       xpath=//android.view.View[@content-desc="Digite sua senha"]
${BOLETO_BTN_CONFIRMAR_SENHA}                    xpath=//android.widget.Button[@content-desc="Confirmar"]
${BOLETO_MSG_BOLETO_PAGO}                        xpath=//android.view.View[@content-desc="Pronto! Boleto pago com sucesso :)"]
${BOLETO_TXT_VALOR_BOLETO_PAGO}                  xpath=//android.view.View[contains(@content-desc,"R$")]
${BOLETO_BTN_VER_COMPROVANTE}                    xpath=//android.widget.Button[@content-desc="Ver comprovante"]
${BOLETO_TXT_TELA_COMPROVANTE}                   xpath=//android.view.View[@content-desc="Comprovante"]
${BOLETO_BTN_EXTRATO}                            xpath=//android.widget.Button[@content-desc="Ver, meu, extrato"]
${BOLETO_BTN_MEU_EXTRATO}                        xpath=//android.widget.Button[@content-desc="Meu extrato"]
${BOLETO_BTN_EXTRATO}                            xpath=//android.widget.Button[@content-desc="Ver meu extrato"]
${BOLETO_LABEL_EXTRATO}                          xpath=(//android.widget.TextView[contains(@text,'Pagamento de titulos')])[1]
${BOLETO_COMPROVANTE_EXTRATO}                    xpath=//android.widget.TextView[@text='Comprovante de pagamento']
${BOLETO_COMPROVANTE_PAG_EXTRATO}                xpath=//android.widget.TextView[@text='Pagamento fatura bmg']
${BOLETO_BTN_ACESSAR}                            xpath=//android.view.View[@content-desc="Acessar"]
${BOLETO_BTN_REENVIAR_CODIGO}                    id=${prefixo_qa}/buttonFragmentValidateCodeTokenDescriptionResend
${BOLETO_MSG_SALDO_INSUFICIENTE}                 xpath=//android.view.View[contains(@content-desc,"Saldo insuficiente")]
${BOLETO_BTN_VENCIDOS}                           xpath=//android.view.View[contains(@content-desc,"Vencidos")]
${BOLETO_BTN_A_VENCER}                           xpath=//android.view.View[contains(@content-desc,"A vencer")]
${BOLETO_SELECT_DIA_VENCIMENTO}                  xpath=//android.view.View[contains(@content-desc,"Dia do vencimento - ")]
${BOLETO_SELECT_AGENDAR_PAGAMENTO}               xpath=//android.view.View[@content-desc="Agendar pagamento"]
${BOLETO_BTN_CALENDARIO_AGENDAMENTO}             xpath=//android.widget.EditText
${BOLETO_BTN_SELECIONAR_DATA}                    xpath=//android.widget.Button[@content-desc="Selecionar esta data"]
${BOLETO_BTN_CONFIRMAR_PAGAMENTO}                xpath=//android.widget.Button[@content-desc="Confirmar pagamento"]
${BOLETO_BTN_CONFIRMAR_AGENDAMENTO}              xpath=//android.widget.Button[@content-desc="Confirmar agendamento"]
${BOLETO_MSG_BOLETO_AGENDADO}                    xpath=//android.view.View[@content-desc="Pronto! Boleto agendado ;)"]
${BOLETO_BTN_VOLTAR_AGENDADO}                    xpath=//android.widget.Button[@content-desc="Voltar"]
${BOLETO_MSG_COMPROVANTE_AGENDADO}               xpath=//android.view.View[contains(@content-desc,'Pronto! Boleto agendado')]
${BOLETO_MSG_COMPROVANTE_AGENDADO}               xpath=//android.view.View[contains(@content-desc,'Este boleto está agendado')]
${BOLETO_BTN_CANCELAR_AGENDAMENTO}               xpath=//android.widget.Button[@content-desc="Cancelar agendamento"]
${BOLETO_BTN_QUERO_CANCELAR}                     xpath=//android.widget.Button[@content-desc="Quero cancelar"]
${BOLETO_TXT_BOLETOS_EMITIDOS}                   xpath=//android.view.View[contains(@content-desc,'boletos emitidos em seu CPF')]
${BOLETO_BTN_TENTAR_NOVAMENTE}                   xpath=//android.widget.Button[@content-desc="Tentar novamente"]
${BOLETO_BTN_PAGAR_CONTA}                        xpath=//android.widget.Button[@content-desc="Pagar conta"]
${BOLETO_TEXTVIEW_VALOR_DEPOSITO}                id=${prefixo_${ENV}}/valor_edit_text
${BOLETO_TEXTVIEW_DATA_VENCIMENTO}               id=${prefixo_${ENV}}/data_vencimento_edit_text
${BOLETO_BTN_GERAR_BOLETO}                       id=${prefixo_${ENV}}/gerar_boleto_button
${BOLETO_OK_DATA_VENCIMENTO}                     id=android:id/button1
${BOLETO_SETA_PROXIMO_MES}                       id=android:id/next
${BOLETO_SETA_MES_ANTERIOR}                      id=android:id/prev
${BOLETO_TEXTVIEW_DATA_SUPERIOR}                 xpath=//android.widget.TextView[contains(@text,'Data deve ser menor que')]
${BOLETO_BTN_CODIGO_BARRAS}                      id=${prefixo_qa}/layout
${BOLETO_BTN_CODIGO_BARRAS}                      xpath=//android.widget.Button[@content-desc="Código de barras"]
${BOLETO_BTN_DIGITAR_CODIGO_BARRAS}              xpath=//android.widget.Button[contains(@text,'DIGITAR CÓDIGO DE BARRAS')]
${BOLETO_INPUT_CODIGO_BARRAS}                    id=${prefixo_qa}/codigoBarras
${BOLETO_BTN_CONTINUAR}                          id=${prefixo_qa}/continuar
${BOLETO_TXT_CODIGO_BARRAS_INVALIDO}             xpath=//android.widget.TextView[@text='Código de barras inválido']
${BOLETO_BTN_OK}                                 id=${prefixo_qa}/ok_entendi_button
${BOLETO_BTN_DIGITAR_COD_BARRA}                  id=${prefixo_qa}/digitar_codigo_barras
${BOLETO_BTN_TECLADO_PRONTO}                     xpath=//android.widget.FrameLayout[@content-desc="Pronto"]
${BOLETO_BTN_TECLADO_OK}                         xpath=//android.view.ViewGroup[@content-desc="OK"]/android.widget.TextView
${BOLETO_TXT_COD_BARRA}                          xpath=//android.widget.TextView[@text='Digite o código']
${BOLETO_TXR_VER_COMPROVANTE}                    xpath=//android.widget.Button[contains(@text,'Ver comprovante')]
${BOLETO_CAMPO_COD_BARRA}                        id=${prefixo_qa}/codigoBarras
${BOLETO_BTN_CONTINUAR_PAGAMENTO}                id=${prefixo_qa}/pagar
${BOLETO_TXT_COMPARTILHAR}                       xpath=//android.widget.Button[contains(@text,'Compartilhar')]
${BOLETO_BTN_FECHAR_SUCESSO}                     xpath=(//android.widget.Button)[1]
${BOLETO_BTN_MINHA_CONTA_SUCESSO}                xpath=//android.widget.Button[@content-desc="Minha Conta"]
${BOLETO_BTN_NOVO_PAG_SUCESSO}                   xpath=//android.widget.Button[@content-desc="Novo Pagamento"]
${BOLETO_BTN_VER_DETALHES}                       xpath=//android.widget.Button[@content-desc="Ver mais detalhes"]
${BOLETO_DETALHES_NOME_PAGADOR}                  xpath=(//android.view.View[@content-desc='Nome pagador']//following-sibling::android.view.View)[1]
${BOLETO_DETALHES_CPF_CNPJ}                      xpath=(//android.view.View[@content-desc='CPF/CNPJ pagador']//following-sibling::android.view.View)[1]
${BOLETO_DETALHES_VALOR}                         xpath=(//android.view.View[@content-desc='Valor original do documento']//following-sibling::android.view.View)[1]
${BOLETO_DETALHES_DESCONTO}                      xpath=(//android.view.View[@content-desc='Desconto']//following-sibling::android.view.View)[1]
${BOLETO_DETALHES_JUROS}                         xpath=(//android.view.View[@content-desc='Juros/Mora']//following-sibling::android.view.View)[1]
${BOLETO_DETALHES_MULTAS}                        xpath=(//android.view.View[@content-desc='Multas']//following-sibling::android.view.View)[1]
${BOLETO_DETALHES_ENCARGOS}                      xpath=(//android.view.View[@content-desc='Total de encargos']//following-sibling::android.view.View)[1]
${BOLETO_DETALHES_TOTAL}                         xpath=(//android.view.View[@content-desc='Total a pagar']//following-sibling::android.view.View)[1]
${BOLETO_CAMPO_VALOR_DEPOSITO}                   id=${prefixo_qa}/valor_edit_text
${BOLETO_TXT_ERRO_VALOR_DEPOSITO}                id=${prefixo_qa}/textinput_error
${BOLETO_BTN_OK_CALENDARIO}                      xpath=//android.widget.Button[contains(@text,'OK')]
${BOLETO_TXT_BOLETO_GERADO_COM_SUCESSO}          xpath=//android.widget.TextView[contains(@text, 'Boleto bancário gerado com sucesso')]
${BOLETO_CODIGO_DE_BARRAS}                       id=${prefixo_qa}/codigo_barra_text_view
${BOLETO_BTN_COPIAR_CODIGO}                      xpath=//android.widget.Button[contains(@text,'COPIAR CÓDIGO')]
${BOLETO_BTN_BAIXAR_CODIGO}                      xpath=//android.widget.TextView[contains(@text, 'BAIXAR BOLETO')]
${BOLETO_CALENDARIO_PROXIMO_MES}                 xpath=//android.widget.ImageView[@content-desc="Go to next"]
${BOLETO_CALENDARIO_BTN_OK}                      id=android:id/button1
${BOLETO_BTN_LIMITE_OK}                          id=br.com.bancobmg.bancodigital.qa:id/botao
${BTN_PAGAR_PIX}                                 xpath=//android.view.View[@content-desc="Pix"]
${BTN_PAGAR_CONTA}                               xpath=//android.view.View[@content-desc="Pagar conta"]
${BTN_TRANSFERIR_DINHEIRO}                       xpath=//android.view.View[@content-desc="Transferir dinheiro"]
${BTN_SACAR_DINHEIRO}                            xpath=//android.view.View[@content-desc="Sacar dinheiro"]
${BTN_PAGAR_RECARREGAR_CELULAR}                  xpath=//android.view.View[@content-desc="Recarregar celular"]
${BTN_PAGAR_BOLETOS_DDA}                         xpath=//android.view.View[@content-desc="Boletos DDA"]
${BTN_DEBITO_AUTOMATICO}                         xpath=//android.view.View[@content-desc="Débito automático"]
${BTN_CODIGO_BARRAS}                             xpath=//android.widget.TextView[@text='Código de Barras']
${SENHA_INVALIDA_BOLETOS}                        xpath=//android.view.View[contains(@content-desc,'Senha inválida.')]

*** Keywords ***
Inserir senha válida boletos
    Verificar se elemento está visível com tempo de espera    ${BOLETO_TXT_DIGITE_SENHA}    60s
    Sleep    2s
    Inserir texto no elemento selecionado    ${boletos.senha}
    Clicar no botao    ${BOLETO_BTN_CONFIRMAR_SENHA}
    Sleep    5s
    Inserir texto no elemento selecionado    ${boletos.senha}

Pegar data anterior        
    [Arguments]    ${dias}
    ${current_date} =      Get Current Date    result_format=%Y-%m-%d
    ${day_before} =        Subtract Time From Date    ${current_date}    ${dias} days
    ${data_anterior} =     Convert Date    ${day_before}    result_format=%d
    Log                    ${data_anterior}
    Set Global Variable    ${data_anterior}

Pegar data posterior
    [Arguments]    ${dias}
    ${current_date} =       Get Current Date    result_format=%Y-%m-%d
    ${day_after} =          Add Time To Date    ${current_date}    ${dias} days
    ${data_posterior} =     Convert Date        ${day_after}    result_format=%d
    ${data_posterior}       Evaluate            "${data_posterior}".lstrip("0")
    Log                     ${data_posterior}
    Set Global Variable     ${data_posterior}
    ${data_toda_posterior} =     Convert Date    ${day_after}    result_format=%d/%m/%Y
    Log                     ${data_toda_posterior}
    Set Global Variable     ${data_toda_posterior}
    Log                     ${current_date}
    Set Global Variable     ${current_date}
    
Pegar data final de semana
    ${current_date}=        Get Current Date
    ${current_weekday}=     Convert Date    ${current_date}    result_format=%w
    Log To Console   ------ ${current_weekday}
    ${days_to_add}=         Evaluate    (7 - ${current_weekday}) % 7
    Log to console    ${days_to_add}
    ${next_date}=           Add Time To Date    ${current_date}    ${days_to_add} days
    Log To Console    ${next_date}
    ${next_weekday}=        Convert Date    ${next_date}     result_format=%d/%m/%Y
    Log To Console    ${next_weekday}
    [Return]    ${next_weekday}

Gerar dois boletos depósitos via app
    Clicar no botao    ${BOLETO_BTN_OK_ENTENDI_MAIUSCULO} 
    Quando informo um valor para depósito via boleto                            ${boletos.valor_minimo_deposito}
    Verificar se gerou boleto depósito
    Swipe para encontrar elemento            90    40    10      40     100	     ${HOME_BTN_FAZER_DEPOSITO}
    Quando informo um valor para depósito via boleto                            ${boletos.valor_minimo_deposito}
    Verificar se gerou boleto depósito
    Swipe para encontrar elemento            90    40    10      40     100	     ${HOME_BTN_FAZER_DEPOSITO}

Verificar se gerou boleto depósito
    Wait Until Page Does Not Contain Element    ${PIX_BTN_TOKEN_LOADING}        timeout=20
    ${FECHAR}=    Run Keyword And Return Status    Element Should Be Visible    ${FECHAR_MODAL_BOLETO_GERADO}
    IF    '${FECHAR}' == '${true}'
        Clicar no botao    ${FECHAR_MODAL_BOLETO_GERADO}
    ELSE
        Clicar no botao    ${BOLETO_BTN_LIMITE_OK}    
        Clicar no botao    ${BOLETO_BTN_FECHAR_SUCESSO}
    END