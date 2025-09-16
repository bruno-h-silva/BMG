*** Settings ***
Resource    ../resources/base.robot
Library    XML

*** Keywords ***
###DADO
Dado que acessei a funcionalidade do Divide conta
    [Arguments]                              ${cpf}      ${senha}
    Logar no app                             ${cpf}      ${senha}
    Clicar no botao                          ${BTN_PAGAR_TELA_INICIAL}
    Verificar se elemento está visível com tempo de espera    ${PAGAR_BTN_DIVIDIR_CONTAS}    100s
    Clicar no botao                          ${PAGAR_BTN_DIVIDIR_CONTAS}

Dado que acessei a funcionalidade do Divide conta com uma conta cadastrada
    [Arguments]                              ${cpf}      ${senha}
    Logar no app validando Token SMS                                   ${cpf}      ${senha}
    Clicar no botao                          ${HOME_BTN_MENU}
    Clicar no botao                          ${PAGAR_BTN_DIVIDIR_CONTAS_MENU_LAT}
    Sleep    15
      
Dado que acessei a funcionalidade do Divide conta após validar Token Cartão
    [Arguments]                                     ${cpf}      ${senha}    ${cvv}
    Logar no app validando Token SMS/CARTAO         ${cpf}      ${senha}    ${cvv}
    Clicar no botao                          ${BTN_PAGAR_TELA_INICIAL}
    Verificar se elemento está visível com tempo de espera    ${PAGAR_BTN_DIVIDIR_CONTAS}    100s
    Clicar no botao                          ${PAGAR_BTN_DIVIDIR_CONTAS}

###Quando
Quando o cliente acessa “Ver detalhes” para editar as informações
    Clicar no botao    ${DIVIDE_CONTA_VER_DETALHES}

Quando visualizo a mensagem
    [Arguments]                            ${mensagem}
    Validar mensagem                       ${mensagem}

Quando acesso os detalhes da conta
    Clicar no botao    ${DIVIDE_CONTA_VER_DETALHES}

Quando seleciono as pessoas que irão participar da divisão com "${tipo}"
    [Arguments]            ${nome_conta}      ${valor}
    Clicar no botao para adicionar nova conta
    Adicionar o nome da conta        ${nome_conta}
    Informar o valor total para divisão        ${valor}
    Selecionar o tipo "${tipo}"

Quando clico para remover integrante e redistribuir os valores
    Clicar no botao      ${BTN_EDITAR}
    Clicar no botao      ${DIVIDE_CONTA_BTN_REMOVER_DA_DIVISAO} 
    Clicar no botao      ${DIVIDE_CONTA_BTN_REMOVER_E_REDISTRIBUIR}

E clico para escolher "${qtd}" participante(s)
    Clicar no botao          ${DIVIDE_CONTA_ESCOLHER_PESSOAS}
    IF    '${qtd}' == 'um'
            Clicar no elemento       ${DIVIDE_CONTA_VIEW_CONTATO_1}
            sleep   5 
            Clicar no botao          ${DIVIDE_CONTA_ADICIONAR_NA_DIVISAO}
    ELSE IF    '${qtd}' == 'dois'
            Clicar no elemento       ${DIVIDE_CONTA_VIEW_CONTATO_1}
            Clicar no elemento       ${DIVIDE_CONTA_VIEW_CONTATO_2}
            sleep   5 
            Clicar no botao          ${DIVIDE_CONTA_ADICIONAR_NA_DIVISAO}    
    END

E clico para escolher o mesmo contato
    Clicar no elemento       ${DIVIDE_CONTA_VIEW_CONTATO_1}
    sleep   5 
    Clicar no botao          ${DIVIDE_CONTA_ADICIONAR_NA_DIVISAO}

Quando seleciono as pessoas que irão participar da divisão "por percentual desigual" 
    [Arguments]            ${nome_conta}      ${valor}     
    Clicar no botao para adicionar nova conta
    Adicionar o nome da conta2                 ${nome_conta}
    Informar o valor total para divisão        ${valor}
    Clicar no elemento            ${DIVIDE_CONTA_POR_PERCENTUAL_DESIGUAIL} 
    E clico para escolher "um" participante(s)
    Informar a porcentagem        ${divide_conta.porcentagem_75}
    Informar a porcentagem        ${divide_conta.porcentagem_25}

Quando acesso ver detalhes editando o status de pagamento
    Clicar no botao    ${BTN_VER_DETALHES}
    Clicar no botao    ${DIVIDIR_CONTA_BTN_EDITAR_VALOR}
    Clicar no botao    ${BTN_MARCAR_COMO_PAGO}
    Verificar se o texto está visível    ${divide_conta.mensagem.conta_atualizada_sucesso}

Quando acesso ver detalhes editando o status de pagamento de pago para pendente
    Clicar no botao    ${GUIA_PAGOS}
    Clicar no botao    ${BTN_VER_DETALHES}
    Clicar no botao    ${DIVIDIR_CONTA_BTN_EDITAR_VALOR}
    Clicar no botao    ${BTN_MARCAR_COMO_NAO_PAGO}
    Verificar se o texto está visível    ${divide_conta.mensagem.conta_atualizada_sucesso}

Quando insiro um valor superior ao total da conta
    Clicar no botao    ${PIX_TXT_VALOR_UTILIZADO_CONTA}
    Input Text    ${PIX_TXT_VALOR_UTILIZADO_CONTA}    ${divide_conta.valor_total_dividir_20}
    Clicar no botao    ${DIVIDE_CONTA_BTN_PROXIMO}

Quando insiro um valor inferior ao total da conta
    Clicar no botao    ${PIX_TXT_VALOR_UTILIZADO_CONTA}
    Input Text    ${PIX_TXT_VALOR_UTILIZADO_CONTA}    ${divide_conta.valor_pix_5}
    Clicar no botao    ${DIVIDE_CONTA_BTN_PROXIMO}

Quando informo os participantes com o valor
    Clicar no botao    ${CONTATO_SELECIONADO}
    Clicar no botao    ${CONTATO_SELECIONADO_2}
    Clicar no botao    ${DIVIDE_CONTA_ADICIONAR_NA_DIVISAO}
    Clicar no botao    ${PIX_TXT_VALOR_UTILIZADO_CONTA}
    E informo o valor de cada participante      ${divide_conta.valor_contato1_50}        ${divide_conta.valor_contato2_50}

Quando volto para a tela anterior
    Clicar no botao    ${BTN_VOLTAR}
    Clicar no botao    ${BTN_NAO_SALVAR}

Quando clico no campo "Pagamento até"
    sleep  2
    Swipe para baixo      
    clicar no elemento             ${BOLETO_BTN_ACESSAR}   

Quando crio uma conta  
    Quando seleciono as pessoas que irão participar da divisão com "por valores"                    ${divide_conta.nome_conta_1}     ${divide_conta.valor_total_100}
    E clico para escolher "um" participante(s)
    E informo o valor de cada participante      ${divide_conta.valor_contato1_50}        ${divide_conta.valor_contato2_50}
    E escolho a data de pagamento
    Confirmar a divisão da conta
    Clicar no botao    ${BTN_VOLTAR}
   
E excluo a conta cadastrada
    Clicar no botao    ${BTN_VER_DETALHES}
    Swipe para baixo
    Clicar no botao    ${BTN_EXCLUIR_CONTA}
    Clicar no botao    ${BTN_SIM_PODE_EXCLUIR}

Quando estou na tela de revisão
    E inseri o nome da conta dividindo o valor total por valores
    E informei os valores das pessoas na divisão
    Quando insiro um valor superior ao total da conta
    Clicar no botao    ${BTN_ENTENDI_QUANTIA_MAIOR}
    Clicar no botao    ${DIVIDE_CONTA_BTN_CONFIRMAR_DATA}
    Verificar se elemento está visível    ${DIVIDE_CONTA_BTN_ADICIONAR_PESSOAS}


###E
E clico no contato já selecionado
    Clicar no botao          ${DIVIDE_CONTA_ESCOLHER_PESSOAS}
    Clicar no elemento       ${DIVIDE_CONTA_VIEW_CONTATO_1}
    Clicar no elemento       ${DIVIDE_CONTA_VIEW_CONTATO_SELECIONADO}

E clico para remover integrante e redistribuir os valores
    Clicar no botao      ${BTN_EDITAR}
    Clicar no botao      ${DIVIDE_CONTA_BTN_REMOVER_DA_DIVISAO} 
    Clicar no botao      ${DIVIDE_CONTA_BTN_REMOVER_E_REDISTRIBUIR}

E acessa a opção “Editar conta”
    Swipe para baixo
    Clicar no botao    ${DIVIDIR_CONTA_EDITAR_DADOS} 

E o botão "Dividir nova conta" está habilitado
    Verificar se elemento está visível        ${DIVIDE_CONTA_BTN_NOVA_CONTA}

E informo o valor de cada participante
    [Arguments]    ${valor1}    ${valor2}
    sleep  1
    Inserir valor da divisao         ${valor1}
    sleep  1
    Inserir valor da divisao         ${valor2}   

E informo o valor dos "${qtd}" participante(s)
    IF    '${qtd}' == 'um'
        sleep  1
        Inserir valor da divisao         ${divide_conta.porcentagem_50} 
        Inserir valor da divisao         ${divide_conta.porcentagem_25} 
    ELSE IF    '${qtd}' == 'dois'
        sleep  1
        Inserir valor da divisao         ${divide_conta.porcentagem_33_34} 
        Inserir valor da divisao         ${divide_conta.porcentagem_33_33} 
        Inserir valor da divisao         ${divide_conta.porcentagem_33_33}
    END

E escolho a data de pagamento 
    Escolher a data para pagamento 
  
E removo um integrante
    Clicar no botao      ${DIVIDE_CONTA_BTN_REMOVER_CONTATO}
    Clicar no botao      ${DIVIDE_CONTA_BTN_REMOVER_DA_DIVISAO}  
    Swipe para baixo
 
E altero o valor do participante
    [Arguments]        ${valor}
    Clicar no elemento    ${DIVIDIR_CONTA_BTN_EDITAR_VALOR_1}
    Clicar no botao       ${DIVIDIR_CONTA_BTN_ALTERAR_VALOR}
    Inserir valor da divisao         ${valor}
    Swipe para baixo

E altero o valor do participante excedente 1
    [Arguments]        ${valor}
    Clicar no elemento    ${DIVIDIR_CONTA_BTN_EDITAR_VALOR_1}
    Clicar no botao       ${DIVIDIR_CONTA_BTN_ALTERAR_VALOR}
    Inserir valor da divisao excedente 1         ${valor}
    Swipe para baixo

E altero o valor do participante excedente 2
    [Arguments]        ${valor}
    Clicar no elemento    ${DIVIDIR_CONTA_BTN_EDITAR_VALOR_2}
    Clicar no botao       ${DIVIDIR_CONTA_BTN_ALTERAR_VALOR}
    Inserir valor da divisao excedente 2         ${valor}
    Swipe para baixo

E adiciono um contato já selecionado para dividir
    Clicar no botao          ${DIVIDE_CONTA_BTN_ADICIONAR_PESSOAS}
    E clico para escolher o mesmo contato 

E adiciono dois contatos já selecionado para dividir
    Clicar no botao          ${DIVIDE_CONTA_BTN_ADICIONAR_PESSOAS}
    E clico para escolher "dois" participante(s)

Então visualizo a tela de data para pagamento
    Verificar se elemento está visível        //android.view.View[@content-desc="${data}"]

 Então visualizo o botão "Contato já adicionado"
    Verificar se elemento está visível        ${DIVIDE_CONTA_BTN_CONTATO_JA_CADASTRADO}

###Entao
Entao visualizo esta mesma mensagem ao acessar a tela de contas pagas
    [Arguments]                            ${mensagem}
    Clicar no botao                        ${DIVIDE_CONTA_BTN_PAGOS}  
    Validar mensagem                       ${mensagem}
 
Então devo visualizar a opção de compartilhar a conta
    Verificar se elemento está visível     ${DIVIDE_CONTA_COMPARTILHAR_DIVISAO}
 
Então deve visualizar os detalhes da divisão
    [Arguments]                     ${valor_total}     ${valor1}    ${valor2} 
    Validar valores da divisão      ${valor_total}     ${valor1}    ${valor2} 

Então deve visualizar os detalhes da divisão por porcentagem
    [Arguments]                     ${valor1}    ${valor2} 
    Validar valores da divisão por porcentagem      ${valor1}    ${valor2} 
 
Então deve visualizar os detalhes da divisão por três
    [Arguments]                              ${valor_total}     ${valor1}    ${valor2}     ${valor3} 
    Validar valores da divisão por três      ${valor_total}     ${valor1}    ${valor2}     ${valor3} 
 
E entrei em dividir contas
    Clicar no botao    ${BTN_PAGAR_TELA_INICIAL}
    Clicar no botao    ${PAGAR_BTN_DIVIDIR_CONTAS}

E inseri o nome da conta dividindo o valor total por valores
    Clicar no botao    ${DIVIDE_CONTA_BTN_NOVA_CONTA}
    Verificar se elemento está visível    ${INPUT_NOME_CONTA}
    Clicar no botao    ${INPUT_NOME_CONTA}
    Input Text    ${INPUT_NOME_CONTA}    ${divide_conta.nome}
    Clicar no botao    ${DIVIDE_CONTA_BTN_PROXIMO}
    Verificar se elemento está visível    ${PIX_TXT_VALOR_UTILIZADO_CONTA}
    Clicar no botao    ${PIX_TXT_VALOR_UTILIZADO_CONTA}
    Input Text    ${PIX_TXT_VALOR_UTILIZADO_CONTA}    ${divide_conta.valor_total_dividir_20}
    Clicar no botao    ${BTN_POR_VALORES}
    Clicar no botao    ${DIVIDE_CONTA_ESCOLHER_PESSOAS}

E informei os valores das pessoas na divisão
    Clicar no botao    ${CONTATO_SELECIONADO}
    Clicar no botao    ${DIVIDE_CONTA_ADICIONAR_NA_DIVISAO}
    Clicar no botao    ${PIX_TXT_VALOR_UTILIZADO_CONTA}
    Input Text    ${PIX_TXT_VALOR_UTILIZADO_CONTA}    ${divide_conta.valor_total_dividir_20}
    Clicar no botao    ${DIVIDE_CONTA_BTN_PROXIMO}

E informo o valor de cada participante menor que o total da conta
    Clicar no botao    ${PIX_TXT_VALOR_UTILIZADO_CONTA}
    Input Text    ${PIX_TXT_VALOR_UTILIZADO_CONTA}    ${divide_conta.valor_total_dividir_5}
    Clicar no botao    ${DIVIDE_CONTA_BTN_PROXIMO}
    Clicar no botao    ${PIX_TXT_VALOR_UTILIZADO_CONTA}
    Input Text    ${PIX_TXT_VALOR_UTILIZADO_CONTA}    ${divide_conta.valor_total_dividir_5}
    Clicar no botao    ${DIVIDE_CONTA_BTN_PROXIMO}

E desejo dividir uma conta por valor sem participar da divisão
    Clicar no botao    ${DIVIDE_CONTA_BTN_NOVA_CONTA}
    Verificar se elemento está visível    ${INPUT_NOME_CONTA}
    Clicar no botao    ${INPUT_NOME_CONTA}
    Input Text    ${INPUT_NOME_CONTA}    ${divide_conta.nome}
    Clicar no botao    ${DIVIDE_CONTA_BTN_PROXIMO}
    Verificar se elemento está visível    ${PIX_TXT_VALOR_UTILIZADO_CONTA}
    Clicar no botao    ${PIX_TXT_VALOR_UTILIZADO_CONTA}
    Input Text    ${PIX_TXT_VALOR_UTILIZADO_CONTA}    ${divide_conta.valor_total_100}
    Clicar no botao    ${BTN_POR_VALORES}
    Clicar no botao    ${BTN_PARTICIPAR_DIVISAO}
    Clicar no botao    ${DIVIDE_CONTA_ESCOLHER_PESSOAS}

E visualizo que possuo uma conta atrasada
    Verificar se elemento está visível    ${TXT_CONTA_ATRASADA}
    Verificar se elemento está visível    ${TXT_DESC_CC_DIVIDR_CONTA_VALOR}
    Verificar se elemento está visível    ${TXT_DESC_CC_DIVIDR_CONTA_DATA}

E clico em ver detalhes fazendo algumas alterações na conta sem salvar
    Clicar no botao    ${BTN_VER_DETALHES}
    Swipe para baixo
    Clicar no botao    ${DIVIDIR_CONTA_EDITAR_DADOS}
    Clicar no botao    ${EDITAR_NOME_CONTA}
    Input Text    ${EDITAR_NOME_CONTA}    ${divide_conta.nome}
    Clicar no botao    ${EDITAR_VALOR_CONTA}
    Input Text    ${EDITAR_VALOR_CONTA}    ${divide_conta.valor_total_dividir_20}
    Press Keycode    66
    Clicar no botao    ${EDITAR_DATA_PAGAMENTO}
    Clicar no botao    ${BTN_CALENDARIO_PROXIMO_MES}
    Verificar se elemento está visível    ${DIA_ESCOLHIDO_PAGAMENTO}
    Clicar no botao    ${DIA_ESCOLHIDO_PAGAMENTO}
    Clicar no botao    ${DIVIDE_CONTA_BTN_CONFIRMAR_DATA}

###Entao
Então devo visualizar a mensagem “Conta excluída com sucesso! :)”
    Verificar se o texto está visível    ${mensagem.excluir_conta}

Então deve conseguir realizar alterações na conta
    Verificar se elemento está visível    ${TXT_EDITAR_CONTA}
    Clicar no botao    ${DIVIDIR_CONTA_BTN_EDITAR_VALOR_1}
    Clicar no botao    ${DIVIDIR_CONTA_BTN_ALTERAR_VALOR} 
    Clicar no botao    ${DIVIDIR_CONTA_BTN_PROXIMO}
    Clicar no botao    ${DIVIDIR_CONTA_BTN_EDITAR_VALOR_2}
    Clicar no botao    ${DIVIDIR_CONTA_BTN_ALTERAR_VALOR} 
    Clicar no botao    ${DIVIDIR_CONTA_BTN_PROXIMO}
    Swipe para baixo
    Clicar no botao    ${DIVIDIR_CONTA_BTN_SALVAR}          
 
Então não deve exibir o nome do cliente nos detalhes
    Page Should Not Contain Text    ${divide_conta.nome_usuario}

Então nenhuma alteração foi feita na minha conta
    Verificar se elemento está visível    ${TXT_DESC_CC_DIVIDR_CONTA_VALOR}
    Verificar se elemento está visível    ${TXT_DESC_CC_DIVIDR_CONTA_VALOR}

Então deve conseguir modificar a situação do integrante
    Clicar no botao    ${GUIA_PAGOS}
    Clicar no botao    ${BTN_VER_DETALHES}
    Clicar no botao    ${DIVIDIR_CONTA_BTN_EDITAR_VALOR}
    Clicar no botao    ${BTN_MARCAR_COMO_NAO_PAGO}
    Verificar se o texto está visível    ${divide_conta.mensagem.conta_atualizada_sucesso}

Então não vejo o botão "Adicionar na divisão" selecionado
    Verificar se elemento não está visível    ${DIVIDE_CONTA_ADICIONAR_NA_DIVISAO}  
    
Então deve conseguir modificar a situação do integrante de pago para pendente
    Clicar no botao    ${BTN_VER_DETALHES}
    Clicar no botao    ${DIVIDIR_CONTA_BTN_EDITAR_VALOR}
    Clicar no botao    ${BTN_MARCAR_COMO_PAGO}
    Verificar se o texto está visível    ${divide_conta.mensagem.conta_atualizada_sucesso}

Então adiciono um novo integrante
    Clicar no botao    ${DIVIDE_CONTA_BTN_ADICIONAR_PESSOAS}
    Verificar se elemento está visível    ${ACRESCENTAR_SELECIONADO}
    Clicar no botao    ${ACRESCENTAR_SELECIONADO}
    Clicar no botao    ${DIVIDE_CONTA_ADICIONAR_NA_DIVISAO}
    Verificar se elemento está visível    ${PIX_TXT_VALOR_UTILIZADO_CONTA}
    Clicar no botao    ${PIX_TXT_VALOR_UTILIZADO_CONTA}
    Input Text    ${PIX_TXT_VALOR_UTILIZADO_CONTA}    ${divide_conta.valor_total_dividir_20}
    Clicar no botao    ${DIVIDE_CONTA_BTN_PROXIMO}
    Verificar se elemento está visível    ${CONTATO_TELA_DIVISAO_3}
