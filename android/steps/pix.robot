*** Settings ***
Resource    ../resources/base.robot

*** Keywords ***
#### DADO
Dado que estou na home do pix CPNJ
    [Arguments]                              ${cpf}      ${senha}
    Fazer login e ir para a home CNPJ             ${cpf}      ${senha}
    Clicar no botao    ${PIX_VIEW_HOME_PIX}
    Clicar no botao    ${PIX_BTN_IR}

Dado que estou na tela de favorecidos pix 
    [Arguments]                              ${cpf}      ${senha}
    Fazer login e ir para a home             ${cpf}      ${senha}  
    Pagar com Pix
 
Dado que estou na tela Forma de pagamento
    [Arguments]                              ${cpf}      ${senha}        ${valor}
    Fazer login e ir para a home             ${cpf}      ${senha} 
    Pagar com Pix
    Abrir a tela de pagamento pix                                        ${valor} 
  
Dado que estou na tela para informa um favorecido pix
    [Arguments]                              ${cpf}      ${senha}      
    Fazer login e ir para a home             ${cpf}      ${senha} 
    Pagar com Pix

Dado que estou na tela Saldo da conta               
    [Arguments]                              ${cpf}      ${senha}        
    Fazer login e ir para a home             ${cpf}      ${senha} 
    Pagar com Pix
    Adicionar a chave pix
    Clicar na chave pix
    Clicar no botao                                  ${PIX_TEXTVIEW_TOQUE_PARA_MOSTRAR}

Dado que estou na tela de Revisão
    [Arguments]          ${pix}     ${senha}     ${valor_pix}    ${elemento}
    Dado que estou na tela Forma de pagamento                                           ${pix}     ${senha}     ${valor_pix}    
    E seleciono a opção Cartão de crédito
    Quando verifico a tela Revisão e clico no botão                                     ${elemento}


Dado que estou na tela de Valor do Pix
    [Arguments]    ${cpf}    ${senha}
    Dado que estou na tela de enviar pix com token habilitado    ${cpf}    ${senha}       
    Adicionar a chave pix
    Clicar na chave pix

Dado que estou na tela Enviar Pix
    [Arguments]    ${cpf}    ${senha}
    Dado que estou na tela de enviar pix com token habilitado    ${cpf}    ${senha}

Dado que estou na home do pix
    [Arguments]                              ${cpf}      ${senha}
    Fazer login e ir para a home             ${cpf}      ${senha}
    Ir para home do pix
    Clicar no botao    ${PIX_BTN_IR}

Dado que estou na home do pix sem duda
    [Arguments]                              ${cpf}      ${senha}
    Fazer login e ir para a home sem duda             ${cpf}      ${senha}

Dado que estou no "Meus contatos pix" com token habilitado
   [Arguments]    		       ${cpf}    ${senha}
   Logar no app validando Token SMS    ${cpf}    ${senha}
   Ir para a home pix
   Clicar no botao             ${PIX_BTN_IR}
   Sleep    3s
   Swipe rigth to element                 ${PIX_BTN_MEUS_CONTATOS}
   Clicar no botao                        ${PIX_BTN_MEUS_CONTATOS}

Dado que estou na tela "Escolha um banco"
    [Arguments]    ${cpf}    ${senha}
    Dado que estou na home do pix    ${cpf}    ${senha}
    Quando clico no menu “Meus contatos Pix”
    Clicar no botao    ${PIX_BTN_CADASTRO_NOVO_CONTATO}

    Clicar no botao    ${PIX_BTN_TIPO_CHAVE_AG_CC}

Dado que estou na tela "Tipo de chave"
    [Arguments]    ${cpf}    ${senha}
    Dado que estou na home do pix    ${cpf}    ${senha}
    Quando clico no menu “Meus contatos Pix”
    Clicar no botao    ${PIX_BTN_CADASTRO_NOVO_CONTATO}

Dado que estou na tela "Dados bancários"
    [Arguments]    ${cpf}    ${senha}
    Dado que estou na home do pix    ${cpf}    ${senha}
    Quando clico no menu “Meus contatos Pix”
    Clicar no botao    ${PIX_BTN_CADASTRO_NOVO_CONTATO}
    Clicar no botao    ${PIX_BTN_TIPO_CHAVE_AG_CC}
    Clicar no botao    ${PIX_SELECT_1_BANCO}

Dado que estou dentro da funcionalidade Faixa de horário noturna
    [Arguments]                              ${cpf}      ${senha}
    Fazer login e ir para a home             ${cpf}      ${senha} 
    Ir para a home pix
    Clicar no botao                          ${PIX_BTN_IR}
    Swipe rigth to element                   ${PIX_BTN_MEUS_LIMITES_PIX}  
    Clicar no botao                          ${PIX_BTN_MEUS_LIMITES_PIX} 
    Clicar no botao                          ${PIX_VIEW_FAIXA_HORARIO_NOTURNO}  

Dado que acessei a funcionalidade de Enviar PIX no app do BMG
    [Arguments]                              ${cpf}      ${senha}
    Fazer login e ir para a home             ${cpf}      ${senha} 
    Pagar com Pix
    Clicar no botao    ${PIX_TXTVIEW_NOME_CONTATO}
    Clicar no botao    ${PIX_TXTVIEW_CHAVE_CONTATO}

Dado que cliquei no botão "Alterar horário noturno"
    [Arguments]                              ${cpf}      ${senha}
    Fazer login e ir para a home             ${cpf}      ${senha} 
    Clicar no botao                          ${PIX_VIEW_HOME_PIX}
    Clicar no botao                          ${PIX_BTN_IR}
    Seguir para alterar horario noturno 

Dado que estou na tela de Revisão do Pix
    [Arguments]                                  ${pix}     ${senha}     ${valor_pix}
    Dado que estou na tela Forma de pagamento    ${pix}     ${senha}     ${valor_pix}    
    #Quando seleciono a opção Saldo da conta

Dado que estou na tela de informar o código do pix
    [Arguments]                                  ${cpf}    ${senha}       
    Dado que estou na home do pix                ${cpf}    ${senha}
    Quando seleciono a opção pagar e pular com QR code
    Pular modal Cadastro de chave

Dado que vejo a modal de sucesso do envio do Pix
    [Arguments]    ${cpf}    ${senha}
    Logar no app validando Token SMS    ${cpf}    ${senha}
    Fazer pix com chave    ${pix.email_destinatario}    ${pix.valor_pix_01}

Dado que estou na home do pix com token habilitado
   [Arguments]    		       ${cpf}    ${senha}
   Logar no app validando Token SMS resumido    ${cpf}    ${senha}
   Ir para home do pix 
   Clicar no botao             ${PIX_BTN_IR}

Dado que estou na tela de enviar pix com token habilitado
   [Arguments]    		       ${cpf}    ${senha}
   Logar no app validando Token SMS    ${cpf}    ${senha}
   Pagar com Pix

Dado que estou na home do minhas chaves com token habilitado
   [Arguments]    		                   ${cpf}    ${senha}
   Logar no app validando Token SMS        ${cpf}    ${senha}
   Ir para home do pix 
   Clicar no botao                         ${PIX_BTN_IR}
   Swipe para baixo
   Clicar no botao                         ${PIX_CADASTRAR_NOVA_CHAVE}
   Verifica a aparicao do walkthrough minhas chaves


Dado que estou na tela de agendamento pix       
    [Arguments]        ${cpf}    ${senha}      ${valor}
    Fazer login e ir para a home             ${cpf}      ${senha}  
    Pagar com Pix
    Quando insiro o valor                    ${valor}                                                
    E clico no toggle Agendar pagamento

Dado que vejo a modal de sucesso da conclusão do Pix 
    [Arguments]    ${cpf}          ${senha}       ${chave_pix}   ${valor_pix}     ${forma_pgto}        
    Dado que estou na tela de favorecidos pix                         ${cpf}           ${senha}
    E informo uma chave pix                                           ${chave_pix}
    E informo um valor válido selecionando a forma de pagamento       ${valor_pix}     
    #E continuo para a revisão do pagamento com o saldo
    Então sou direcionado para a tela de sucesso com token SMS                     

Dado que vejo a modal de sucesso da conclusão do Pix realizado com cartão de crédito
    [Arguments]    ${cpf}          ${senha}       ${chave_pix}   ${valor_pix}     ${forma_pgto}        
    Dado que estou na home do pix                                     ${cpf}           ${senha}
    E informo uma chave pix                                           ${chave_pix}
    E informo um valor válido selecionando a forma de pagamento       ${valor_pix}     ${forma_pgto}
    E continuo para a revisão do pagamento com cartao
    Então sou direcionado para a tela de sucesso com token SMS       

Dado que vejo a modal de sucesso da conclusão do Pix realizado com Sado + cartão de crédito
    [Arguments]    ${cpf}          ${senha}       ${chave_pix}    ${valor_pix}    ${valor_Saldo}    ${forma_pgto}        
    Dado que estou na home do pix                                     ${cpf}           ${senha}
    E informo uma chave pix                                           ${chave_pix}
    E informo um valor válido selecionando a forma de pagamento       ${valor_pix}     ${forma_pgto}
    Quando informo o valor para usar o saldo da conta                 ${valor_Saldo}
    E continuo para a revisão do pagamento com cartao
    Então sou direcionado para a tela de sucesso com token SMS    
      
Dado que vejo a modal de sucesso da conclusão do Pix realizado com forma de pagamento saldo + cartão
   [Arguments]				${cpf}		${senha}	${destinatario}		${valor}		${valor_conta}
   Dado que estou na home do pix com token habilitado		${cpf}		${senha}
   Quando realizo um pix selecionando a forma de pagamento Saldo + Cartão           ${destinatario}		${valor}		${valor_conta}
   Então é apresentado o texto “Solicitação de pagamento Pix foi realizada com sucesso”

Dado que estou no detalhes do contato na tela "Contato Pix"
    [Arguments]                              ${cpf}      ${senha}
    Fazer login e ir para a home             ${cpf}      ${senha}
    Clicar no botao                          ${PIX_VIEW_HOME_PIX}
    Clicar no botao                          ${PIX_BTN_IR}
    Clicar no botao                          ${PIX_BTN_ENVIAR_PIX}
    Clicar no botao                          ${CONTATO_SALVO}

Dado que estou na home conta bloqueada
    [Arguments]                              ${cpf}      ${senha}
    Fazer login e ir para a home conta bloqueada             ${cpf}      ${senha}
    
Dado que estou na home do pix com token cvv habilitado
   [Arguments]    		       ${cpf}    ${senha}    ${cvv}
   Logando no app validando Token CVV    ${cpf}    ${senha}    ${cvv}
   Clicar no botao             ${PIX_VIEW_HOME_PIX}
   Clicar no botao             ${PIX_BTN_IR}

Dado que tenho um QR code dinâmico        
   [Arguments]      ${cpf}    ${senha}     
   Gerar QR code dinâmico       ${cpf}    ${senha} 
   Swipe Up
   clicar no botao              ${PIX_TXT_VIEW_MINHA_CONTA} 
   Sair do app
 
 Dado que estou na home do pix com token SMS habilitado
   [Arguments]    		       ${cpf}    ${senha}
   Logar no app validando Token SMS    ${cpf}    ${senha}
   Clicar no botao             ${PIX_VIEW_HOME_PIX}
   Clicar no botao             ${PIX_BTN_IR}
   Verificar se elemento está visível            ${PIX_BTN_ENVIAR_PIX}

#### QUANDO ###########################################################################################

Quando insiro o CPF da mesma conta e o valor do pix
    Clicar no botao        ${TELA_ENVIAR_PIX}
    Input Text             ${INPUT_INSERIR_PIX_DESTINATARIO}    ${pix.cpf_ct162}
    Clicar no botao        ${PIX_BTN_FAZER_PIX_DEST}
    Sleep    10s
    ${STATUS}=    Run Keyword And Return Status    Element Should Be Visible    ${BTN_CONFIRMAR_DADOS}
            IF    '${STATUS}' == '${true}'
                Clicar no botao        ${BTN_CONFIRMAR_DADOS}
            END
    Clicar no botao        ${VALOR_CAPSULA_PIX_20}
    Clicar no botao        ${PIX_BTN_FORMA_PGTO}
    Swipe Up to element    ${PIX_REVISAO_ENVIAR_PIX} 
    Clicar no botao        ${PIX_REVISAO_ENVIAR_PIX}
    #Adicionar senha Token

Quando insiro uma chave aleatória sem formatação
    Inserir texto    ${INPUT_INSERIR_PIX_DESTINATARIO}     ${pix.text_chave_aleatoria}    

Quando insiro um <telefone> válido com o código do país
    Inserir texto    ${INPUT_INSERIR_PIX_DESTINATARIO}     ${pix.telefone_cod_pais}    

Quando verifico o limite mínimo e máximo para a transação
    Verificar se elemento está visível    ${PIX_MODAL_QUAL_VALOR_RECEBER}

Quando seleciono uma data e realizo o agendamento
    Clicar no botao      ${PIX_VIEW_CALENDARIO_AGENDAR}
    Clicar no botao      ${PIX_VIEW_SETA_PROXIMO_MES}
    Clicar no botao      ${PIX_CALENDARIO_DIA_15}
    Clicar no botao      ${PIX_BTN_SELECIONAR_DATA}
    Swipe Up to element    ${PIX_BTN_CONTINUAR_REVISAO}
    Clicar no botao        ${PIX_BTN_CONTINUAR_REVISAO}

Quando estou na tela de revisão do QR Code
    Clicar no botao    ${PIX_BTN_PAGAR_COM_QRCODE}
    Clicar no botao    ${PIX_BTN_PIX_COPIA_COLA}
    Input Text    ${PIX_TXT_COLE_CODIGO_PIX}    ${pix.qr_code}
    Clicar no botao    ${BTN_CONTINUAR}
    Clicar no botao    ${BTN_CONTINUAR_PARA_ESSE_VALOR}


Quando informo um código com valor de pagamento predefinido
    [Arguments]           ${qr_code}   
    Inserir texto             ${PIX_INPUT_QRCODE_COPIA_COLA}     ${qr_code}
    Clicar no botao           ${PIX_BTN_CONTINUE_COLAR_QRCODE}
    Clicar no botao           ${PIX_BTN_CONTINUAR_MINHAS_CHAVE}
    Clicar no botao           ${PIX_BTN_FORMA_PGTO}           
    Swipe up to element       ${PIX_REVISAO_ENVIAR_PIX} 
    Clicar no botao           ${PIX_REVISAO_ENVIAR_PIX} 
    Validar Token - SMS     

Quando verifico a opção Saldo + Cartão
    Wait Until Element Is Visible                    ${PIX_VIEW_PGTO_SALDO_E_CARTAO}

Quando envio o pix para a outra conta
    Clicar no botao    ${TELA_ENVIAR_PIX}
    Sleep    6s
    Input Text  ${INPUT_INSERIR_PIX_DESTINATARIO}    ${pix.cpf_recebedor}
    Clicar no botao    ${PIX_BTN_FAZER_PIX_DEST}
    Clicar no botao    ${VALOR_CAPSULA_PIX_20}
    Clicar no botao    ${PIX_BTN_FORMA_PGTO}
    Swipe Up to element    ${PIX_REVISAO_ENVIAR_PIX}
    Clicar no botao        ${PIX_REVISAO_ENVIAR_PIX}

Quando informo um valor para pagar usando o cartão de crédito 
    [Arguments]                                      ${valor}
    Clicar no botao                                  ${PIX_BTN_ENVIAR_PIX}  
    Abrir a tela de pagamento pix                    ${valor}
    Clicar em Saldo e cartão 
    Wait Until Element Is Visible                    ${PIX_VIEW_SALDO_DISPONIVEL} 
 
Quando verifico o título
    Ver saldo da Conta
 
Quando verifico a opção Saldo na conta
    Wait Until Element Is Visible                    ${PIX_VIEW_PGTO_SALDO_E_CARTAO} 
    Clicar em Saldo e cartão

Quando informo o valor total do saldo na conta corrente
    [Arguments]    ${valor}    
    Abrir a tela de pagamento pix                    ${valor}
    Clicar em Saldo e cartão

Quando clico no botão Desistir do pedido
    Clicar em Saldo e cartão
    Clicar no botao                            ${PIX_VIEW_SALDO_DA_CONTA}
    Inserir texto                              ${PIX_VIEW_SALDO_DA_CONTA}         ${pix.valor_pix_01}
    Clicar no botao                            ${PIX_BTN_SALDO_CONTINUAR} 
    Sleep     5  
    Swipe para baixo
    Swipe para baixo
    Clicar no botao                            ${PIX_BTN_DESISTIR_PEDIDO}
  
Quando clico no botão Continuar para revisão
    Clicar em Saldo e cartão
    Clicar no botao                            ${PIX_VIEW_SALDO_DA_CONTA}
    Inserir texto                              ${PIX_VIEW_SALDO_DA_CONTA}         ${pix.valor_pix_01}
    Clicar no botao                            ${PIX_BTN_SALDO_CONTINUAR} 
    Sleep     5  
    Swipe para baixo
    Clicar no botao                            ${PIX_BTN_CONTINUAR_REVISAO} 

Quando verifico a tela Forma de pagamento
    Ver a tela de pagamento

Quando eu tiver na tela de Enviar PIX
    Verificar se elemento está visível               ${PIX_TXTVIEW_NOME_CONTATO} 

Quando seleciono a opção Cartão de crédito
    Clicar no cartão de crédito

Quando verifico a opção “Cartão de crédito”
    Verificar se elemento está visível          ${PIX_VIEW_PGTO_CARTAO_CREDITO}

Quando verifico a tela Revisão e clico no botão Desistir
    Clicar no botao                            ${PIX_BTN_DESISTIR_PEDIDO}

Quando insiro o valor
    [Arguments]     ${valor}
    Adicionar a chave pix
    Clicar na chave pix
    Adicionar valor pix    ${valor}

Quando verifico o card Minhas chaves
    [Arguments]         ${mensagem}    ${mensagem2}
    Swipe para baixo
    Então o app apresenta o card com o subtítulo Cadastre e gerencie suas chaves Pix    ${mensagem}
    Clicar no botao                         ${PIX_CADASTRAR_NOVA_CHAVE}
    Verifica a aparicao do walkthrough minhas chaves
Quando verifico os dados do cartão
    [Arguments]   ${valor_pix}
    Clicar em Saldo e Cartão
    Informar o valor para usar o saldo da conta        ${valor_pix}
    Clicar no botao                                    ${PIX_BTN_SALDO_CONTINUAR} 

Quando informo o valor para usar o saldo da conta
    [Arguments]   ${valor_pix}
    Informar o valor para usar o saldo da conta         ${valor_pix}
    Clicar no botao                                     ${PIX_BTN_SALDO_CONTINUAR} 
 
Quando clico no botão Ver meu extrato no card Última transação
    Abrir a tela de extrato Pix

Quando valido o Token para ver meu extrato
    Validar Token - SMS 
    Swipe Up to element    ${PIX_REVISAO_MINHA_CONTA} 
    Clicar no botao        ${PIX_REVISAO_MINHA_CONTA} 
    Clicar no botao        ${HOME_BTN_VER_EXTRATO}

Quando verifico o card Última transação
    Clicar no botao                            ${PIX_TXT_VIEW_VER_MEU_EXTRATO}

Quando verifico a tela Revisão e clico no botão 
    [Arguments]     ${elemento} 
    Sleep     5
    Swipe para baixo
    Clicar no botao    ${elemento}

Quando estou na tela Revisão e clico no botão Desistir 
    Sleep     5
    Swipe para baixo
    Clicar no botao                           ${PIX_BTN_DESISTIR_PEDIDO}

Quando estou na tela Revisão e clico no botão Continuar
    Sleep     5
    Swipe para baixo
    Clicar no botao                           ${PIX_BTN_CONTINUAR_REVISAO}

Quando clico no botão Desistir revisao
    Swipe para baixo
    Swipe para baixo
    Swipe para baixo
    Clicar no botao     ${PIX_BTN_DESISTIR_REVISAO}    

Quando verifico as informações no card Minhas informações
    Abrir a tela de extrato Pix

Quando clico no menu “Meus contatos Pix”
    Verificar se elemento está visível    ${PIX_BTN_ENVIAR_PIX} 
    Sleep    3s
    Swipe rigth to element    ${PIX_BTN_MEUS_CONTATOS} 
    Clicar no botao           ${PIX_BTN_MEUS_CONTATOS} 

Quando informo um CPF/CNPJ inválidos
    [Arguments]    ${cpf_invalido}
    Clicar no botao    ${PIX_INPUT_CPF_CNPJ_DADOS_BANCARIO}
    Input Text         ${PIX_INPUT_CPF_CNPJ_DADOS_BANCARIO}    ${cpf_invalido}  

Quando preencho todos os campos da tela
    [Arguments]    ${nome}    ${cpf_cad}    ${agencia}    ${conta}    ${digito}
    Clicar no botao    ${PIX_BTN_TIPO_DE_CONTA}
    Clicar no botao    ${PIX_SELECT_TIPO_CONTA_CORRENTE}
    Inserir texto      ${PIX_INPUT_NOME_DADOS_BANCARIO}        ${nome}
    Inserir texto      ${PIX_INPUT_CPF_CNPJ_DADOS_BANCARIO}    ${cpf_cad}
    Inserir texto      ${PIX_INPUT_AGENCIA_DADOS_BANCARIO}     ${agencia}
    Inserir texto      ${PIX_INPUT_CONTA_DADOS_BANCARIO}       ${conta}
    Inserir texto      ${PIX_INPUT_DIGITO_DADOS_BANCARIO}      ${digito}

Quando seleciono a opção Saldo da conta
    Clicar no botao                           ${PIX_VIEW_PGTO_SALDO}  

Quando eu clicar no botão Ir para enviar Pix
    Clicar no botao        ${PIX_BTN_IR_PARA_ENVIAR_PIX}

Quando informo a senha do token
   Adicionar senha Token
   Verificar se elemento está visível    ${LOGIN_BTN_VAMOS_COMECAR}

Quando seleciono a opção 22hs
    Alterar horario noturno pix         ${PIX_TXT_VIEW_NOTURNO_20h}

Quando clicar no botão "Alterar horário noturno"
    Clicar no botao        ${PIX_TXT_VIEW_ALTERAR_HORARIO_NOTURNO_FAIXA} 

Quando sigo para alterar o horário noturno
    Seguir para alterar horario noturno 
  
Quando clico no botão "Transferir para este número" 
    Clicar no botao        ${PIX_BTN_TRANSFERIR_PARA_NUMERO}

Quando seleciono a opção Saldo + Cartão 
    Clicar no botao        ${PIX_VIEW_PGTO_SALDO_E_CARTAO}

Quando eu tento inserir textos ou caracteres especiais nos campos "CPF/CNPJ", "Agência", "Conta"
    Clicar no botao    ${PIX_INPUT_CPF_CNPJ_DADOS_BANCARIO}
    Press Keycode      77
    Clicar no botao    ${PIX_INPUT_AGENCIA_DADOS_BANCARIO}
    Press Keycode      77
    Clicar no botao    ${PIX_INPUT_AGENCIA_DADOS_BANCARIO}
    Hide Keyboard
    Press Keycode      77

Quando clico para agendar o pagamento
    [Arguments]                  ${valor}
    Quando insiro o Valor        ${valor}
    Clicar no botao              ${PIX_TOGGLE_AGENDAR_PAGAMENTO}

Quando informo o nome ou código da instituição
    [Arguments]      ${instituicao}
    Inserir texto    ${PIX_INPUT_PESQUISE_INSTITUICAO}    ${instituicao}

Quando clico para realizar um QR Code dinâmico
    [Arguments]                    ${valor}
    Clicar no botao                ${PIX_BTN_RECEBER_PIX}
    Clicar no botao                ${PIX_BTN_GERAR_QRCODE_DINAMICO}
    Adicionar valor pix            ${valor}
    Clicar no botao                ${PIX_BTN_FORMA_PGTO}

Quando insiro o valor do qr code a ser gerado maior do que o valor disponível na conta corrente
    [Arguments]                    ${valor}
    Clicar no botao                ${PIX_BTN_RECEBER_PIX}
    ${MODAL_CADASTRO_CHAVE_ON}     Run Keyword And Return Status    Page Should Contain Element        ${BTN_VOLTAR_MODAL_CADASTRO_CHAVE}
    ${MODAL_CADASTRO_CHAVE_OFF}    Run Keyword And Return Status    Page Should Not Contain Element    ${BTN_VOLTAR_MODAL_CADASTRO_CHAVE}
    IF    ${MODAL_CADASTRO_CHAVE_ON}
    Clicar no botao    ${BTN_VOLTAR_MODAL_CADASTRO_CHAVE} 
    Clicar no botao    ${PIX_BTN_RECEBER_PIX}
    ELSE IF    ${MODAL_CADASTRO_CHAVE_OFF}
    Element Should Be Visible    ${PIX_BTN_GERAR_QRCODE_DINAMICO}
    END
    Clicar no botao                ${PIX_BTN_GERAR_QRCODE_DINAMICO}
    Adicionar valor pix            ${valor}
    Clicar no botao                ${PIX_BTN_FORMA_PGTO}

Quando clico para realizar um QR Code estático sem valor
    Clicar no botao                ${PIX_BTN_RECEBER_PIX}
    Clicar no botao                ${PIX_BTN_GERAR_QRCODE_ESTATICO}  
    Clicar no botao                ${PIX_BTN_FORMA_PGTO}
    Clicar no botao                ${PIX_BTN_CHAVE_CADASTRADA}

Quando clico para realizar um QR Code estático com valor
    [Arguments]                    ${valor}
    Clicar no botao                ${PIX_BTN_RECEBER_PIX}
    Clicar no botao                ${PIX_BTN_GERAR_QRCODE_ESTATICO}  
    Adicionar valor pix            ${valor}
    Clicar no botao                ${PIX_BTN_FORMA_PGTO}
    Clicar no botao                ${PIX_BTN_CHAVE_CADASTRADA}

Quando passo um valor acima do meu saldo na conta corrente
    Adicionar valor pix         ${pix.valor_pix_700}

Dado que desejo abrir minha conta BMG           
    [Arguments]       ${email}
    ${CPF_ALEATORIO}=     FakerLibrary.CPF
    Dado que clico em abra sua conta
    preenche cadastro cpf                    ${CPF_ALEATORIO}
    preencher cadastro E-mail                ${email}

Quando realizo a validação do e-mail            
    [Arguments]     ${token}   
    token e-mail                         ${token}

Quando seleciono a opção pagar e pular com QR code
    Clicar no botao    ${PIX_BTN_PAGAR_COM_QRCODE}
    Pular modal QR code

Quando seleciona a opção pagar com QR code
    Clicar no botao    ${PIX_BTN_PAGAR_COM_QRCODE}

Quando validar a senha eletrônica    
    Validar token pix            ${pix.token_cvv_chaves_pix}

Quando aciono o opção de "Ler novamente'
    Sleep    6s
    Clicar no botao    ${PIX_BTN_LER_NOVAMENTE}

Quando clico em "Devolver" Pix
    [Arguments]                     ${valor}
    Sleep    10s
    clicar no botao                 ${RECEBIMENTO_CHAVE_PIX_EXTRATO_PIX}
    Swipe para encontrar elemento   50     50     50    10  1000     ${PIX_BTN_DEVOLVER_PIX}
    Inserir texto                   ${PIX_INPUT_DEVOLVER_PIX}    ${valor}

Quando clico no link Editar do card “Chave selecionada”
    Clicar no botao                       ${PIX_BTN_EDITAR_CHAVE}

Quando informo um código sem valor de pagamento predefinido
    Clicar no botao                          ${PIX_BTN_CONTINUAR_MINHAS_CHAVE}
    Wait Until Page Contains                 R$ 0,00

Quando clico no botão "Ver comprovante"
    Swipe Up to element    ${PIX_BTN_VER_COMPROVANTE}
    Clicar no botão até ele não estar mais visível    ${PIX_BTN_VER_COMPROVANTE}

Quando clico no botão Compartilhar comprovante
    Swipe Up to element    ${PIX_BTN_VER_COMPROVANTE}
    Clicar no botão até ele não estar mais visível    ${PIX_BTN_VER_COMPROVANTE}       
    Swipe Up to element    ${PIX_BTN_COMPARTILHAR_COMPROVANTE}
    Element Should Be Visible    ${PIX_BTN_COMPARTILHAR_COMPROVANTE}
Quando seleciono o contato criado com os dados não correspondentes
   E seleciono o contato pix com a chave Agencia e Conta cadastrado

Quando passo um valor acima do limite permitido na conta corrente
    [Arguments]                 ${valor}
    #Validar saldo da conta 
    Adicionar valor pix         ${valor}

Quando verifico o card "Resumo da operação"
    Verificar se elemento está visível    ${PIX_MODAL_RESUMO_PIX}

Quando clico no botão “Antecipação do Saque-Aniversário FGTS”
    Swipe para encontrar elemento     50    90    50    20     1000        ${PIX_IMG_VIEW_SAQUE_ANIV_FGTS}

Quando realizo um pix selecionando a forma de pagamento Saldo + Cartão
    [Arguments]                        ${destinatario}    ${valor}		${valor_retirar_conta}
    E informo uma chave pix            ${destinatario}
    Realizar um pix utilizando forma de pagamento Saldo + Cartao        ${valor}		${valor_retirar_conta}
  
Quando clico no botão “Precisa de mais dinheiro?”
    Swipe para encontrar elemento     50    90    50    20     1000        ${PIX_IMG_VIEW_PRECISA_MAIS_DINHEIRO} 
 
Quando clico no botão “Minha conta”
    Swipe para encontrar elemento     50    90    50    20     1000        ${PIX_BTN_MINHA_CONTA} 

Quando clico no botão “Ver comprovante do saque”
    Swipe para encontrar elemento     50    80    50    20     500	   ${PIX_TXT_VER_COMPROVANTE_SAQUE}

Quando clico no botão “Enviar PIX”
    Swipe para encontrar elemento   50     50     50    10  2000           ${PIX_REVISAO_ENVIAR_PIX} 

Quando clico no botão “Receber PIX”
    Swipe para encontrar elemento     50    90    50    20     1000    ${PIX_BTN_TELA_SUCESSO_RECEBER_PIX}

Quando verifico as cápsulas de valores preestabelecidas
    Verificar se elemento está visível com tempo de espera    ${CAPSULA_VALORES_PIX}    15

Quando verifico a label "Selecione a chave para enviar"
    Clicar no botao                         ${CONTATO_SALVO}
    Verificar se elemento está visível      ${LABEL_SELEC_CHAVE_ENVIAR}
    Clicar no botao                         ${CHAVE_PIX_VINCULADA_CONTATO}
Quando pesquiso pelo nome ou parte do nome do contato
    Clicar no botao                             ${PIX_BTN_ENVIAR_PIX}
    Clicar no botao                             ${INPUT_INSERIR_PIX_DESTINATARIO}
    Inserir texto no elemento selecionado       ${pix.pesquisa_nome_contato}

Quando pesquiso pelo nome ou parte do nome do contato não cadastrada
    Clicar no botao                             ${PIX_BTN_ENVIAR_PIX}
    Clicar no botao                             ${INPUT_INSERIR_PIX_DESTINATARIO}
    Inserir texto no elemento selecionado       ${pix.nome}

Quando realizo o agendamento com sucesso
    Quando insiro o valor                                                               ${pix.valor_pix}
    E clico no toggle Agendar pagamento
    E seleciono a data na qual ele deve ser feito
    E realizo o agendamento do pix

Quando clico na label “Toque para mostrar”
    Clicar no botao                         ${PIX_BTN_ENVIAR_PIX}
    Clicar no botao                         ${CONTATO_SALVO}
    Clicar no botao                         ${CHAVE_CONTATO_SALVO}
    Clicar no botao                         ${TOQUE_MOSTRAR_SALDO_CONTA}

Quando clico no botão Ajuda
    Clicar no botao                         ${BTN_AJUDA_TELA_VALOR_PIX}

Quando clico na seta para avançar
    Clicar no botao                       ${BTN_PROXIMA_TELA_AJUDA}

Quando clico no botão "Cadastrar nova chave Pix"
    Clicar no botao                         ${PIX_BTN_ENVIAR_PIX}
    Clicar no botao                         ${CONTATO_SALVO}
    Clicar no botao                         ${BTN_CADASTRAR_NOVA_CHAVE_PIX}

Quando excluo a chave aleatoria que adicionei em minhas chaves
    Clicar no botao    ${MINHAS_CHAVES_CHAVE_ALEATORIA_ATIVA}
    Clicar no botao    ${PIX_VIEWGROUP_EXCLUIR_CHAVE}
    Clicar no botao    ${MINHAS_CHAVES_SIM_QUERO_EXCLUIR}
    Inserir senha      ${pix.senha}

Quando excluo a chave celular que adicionei em minhas chaves
    Abrir home do pix após exclusão de chave
    E clico no botão Ver minhas Chaves
    Clicar no botao    ${EXCLUIR_PRIMEIRO_NUMERO_CELULAR}
    Clicar no botao    ${PIX_VIEWGROUP_EXCLUIR_CHAVE}
    Clicar no botao    ${MINHAS_CHAVES_SIM_QUERO_EXCLUIR}
    Inserir senha      ${pix.senha}

Quando excluo a chave cpf que adicionei em minhas chaves
    Clicar no botao    ${MINHAS_CHAVES_CHAVE_ALEATORIA_ATIVA}
    Clicar no botao    ${PIX_VIEWGROUP_EXCLUIR_CHAVE}
    Clicar no botao    ${MINHAS_CHAVES_SIM_QUERO_EXCLUIR}
    Inserir senha      ${pix.senha}


Quando acesso a tela Pix
    Verificar se elemento está visível    ${TELA_ENVIAR_PIX}

Quando insiro uma chave pix
    [Arguments]                                   ${chave_pix}
    Clicar no botao                               ${PIX_BTN_ENVIAR_PIX}
    Inserir texto                                 ${PIX_INPUT_DESTIN}    ${chave_pix}

Quando informo uma chave pix
    [Arguments]                                   ${chave_pix}
    Clicar no botao                               ${PIX_BTN_ENVIAR_PIX}
    Inserir texto                                 ${PIX_INPUT_DESTIN}    ${chave_pix}
    Clicar no botao                               ${PIX_BTN_FAZER_PIX_DEST} 

Quando clico no botão "Ver minhas chaves" do card "Minhas Chaves"
    Swipe para baixo
    Clicar no botao         ${BTN_VER_MINHAS_CHAVES}
    
Quando acrescento dígitos para entrar na formatação CNPJ
    [Arguments]                                   ${chave_pix}
    Clear Text    ${PIX_INPUT_DESTIN}
    Inserir texto                                 ${PIX_INPUT_DESTIN}    ${chave_pix}

E adiciono uma chave aleatoria em minhas chaves
    Clicar no botao    ${CAD_NOVA_CHAVE_PIX}
    Clicar no botao    ${MINHAS_CHAVES_CHAVE_ALEATORIA}
    Clicar no botao    ${BTN_CONFIR_CAD_CHAVE_ALEATORIA}
    E sigo para ativar o token SMS
    Verificar se o texto está visível    ${mensagem.chave_pix_cadastrada_sucesso}

E adiciono uma chave aleatoria 
    Clicar no botao    ${CAD_NOVA_CHAVE_PIX}
    Clicar no botao    ${MINHAS_CHAVES_CHAVE_ALEATORIA}
    Clicar no botao    ${BTN_CONFIR_CAD_CHAVE_ALEATORIA}
    Inserir senha      ${pix.senha}
    Verificar se o texto está visível    ${mensagem.chave_pix_cadastrada_sucesso}
E adiciono uma chave celular em minhas chaves
    Quando realizo o cadastro de mais de uma chave pix do tipo celular

E adiciono uma chave cpf em minhas chaves
    [Arguments]        ${cpf}
    Clicar no botao                         ${PULAR_WALKTHROUGHT_SEM_CHAVES}
    E informo a chave CPF para cadastro       ${cpf}
    Inserir senha               ${pix.senha}
    sleep   5
    Verificar se o texto está visível    ${mensagem.chave_pix_cadastrada_sucesso}
 
Quando clico no botão "Cadastrar nova chave"
    Clicar no botao                         ${PIX_CADASTRAR_NOVA_CHAVE}

Quando o cliente excluiu a unica chave vinculada ao contato
    Clicar no botao    ${BTN_ICONE_LAPIS}
    Clicar no botao    ${BTN_EXCLUIR_CONTATO_PIX}
    Clicar no botao    ${PIX_BTN_PCONFIRMAR_EXCLUSAO}
    Adicionar senha    ${pix.senha}

Quando sigo para a tela de revisão sem agendamento   
    [Arguments]                    ${valor}
    Adicionar valor pix            ${valor}
    clicar no botao                ${PIX_BTN_FORMA_PGTO}

Quando eu clicar no botão "Continua para revisão"
    Verificar se elemento está visível com tempo de espera    ${VALOR_CAPSULA_PIX_50}    5s
    Clicar no botao                ${VALOR_CAPSULA_PIX_50}
    Clicar no botao                ${PIX_BTN_CONTINUAR_PARA_REVISAO}
 
Quando clico na opção "Receber Pix"
    Clicar no botao    ${PIX_BTN_RECEBER_PIX}

Quando clico no botão Enviar o pix
    Clicar no botao         ${PIX_VIEW_HOME_PIX}

Quando clico em 'Ver minhas chaves'
    Swipe para baixo
    Clicar no botao                         ${PIX_CADASTRAR_NOVA_CHAVE}
                                  
Quando clico em 'Ver minhas chaves' sem possuir chaves
    Swipe Up
    Clicar no botao                         ${PIX_CADASTRAR_NOVA_CHAVE}
    Clicar no botao                         ${PULAR_WALKTHROUGHT_SEM_CHAVES}
                    
Quando seleciono uma chave pix
    Clicar no elemento        ${PIX_VIEWGROUP_CHAVE_PIX}

Quando aparece o modal de apagar a chave pix
    E toquei no icone do lapis
    Clicar no botao    ${EXCLUIR_CHAVE_PIX_SECUNDARIA}
    Clicar no botao    ${BTN_APAGAR_CHAVE_PIX}
    Inserir senha    ${pix.senha}

Quando adiciono uma chave aleatoria em minhas chaves
    Clicar no botao                         ${PULAR_WALKTHROUGHT_SEM_CHAVES}
    Clicar no botao    ${CAD_NOVA_CHAVE_PIX}
    Clicar no botao    ${MINHAS_CHAVES_CHAVE_ALEATORIA}
    Clicar no botao    ${BTN_CONFIR_CAD_CHAVE_ALEATORIA}
    Inserir senha      ${pix.senha}
    Verificar se o texto está visível    ${mensagem.chave_pix_cadastrada_sucesso}

Quando sigo para excluir a chave CPF cadastrada
    Swipe Up
    Clicar no elemento        ${PIX_VIEWGROUP_CADASTRAR_NOVA_CHAVE}
    Clicar no botao           ${MINHAS_CHAVES_CHAVE_CPF_ATIVA}

Quando não insiro um valor para geração do qr code
    [Arguments]                    ${valor}
    Clicar no botao                ${PIX_BTN_RECEBER_PIX}
    ${MODAL_CADASTRO_CHAVE_ON}     Run Keyword And Return Status    Page Should Contain Element        ${BTN_VOLTAR_MODAL_CADASTRO_CHAVE}
    ${MODAL_CADASTRO_CHAVE_OFF}    Run Keyword And Return Status    Page Should Not Contain Element    ${BTN_VOLTAR_MODAL_CADASTRO_CHAVE}
    IF    ${MODAL_CADASTRO_CHAVE_ON}
    Clicar no botao    ${BTN_VOLTAR_MODAL_CADASTRO_CHAVE} 
    Clicar no botao    ${PIX_BTN_RECEBER_PIX}
    ELSE IF    ${MODAL_CADASTRO_CHAVE_OFF}
    Element Should Be Visible    ${PIX_BTN_GERAR_QRCODE_DINAMICO}
    END
    Clicar no botao                ${PIX_BTN_GERAR_QRCODE_DINAMICO}
    Adicionar valor pix            ${valor}

Quando verifico as informações do card Minhas informações
    Verificar se elemento está visível    ${TXT_CAMPO_MINHAS_INFORMACOES}
    
Quando insiro o valor maior que R$ 0,00
    [Arguments]                    ${valor}
    Adicionar valor pix            ${valor}
    
Quando seleciono a opção pagar com QR code
    Clicar no botao                       ${PIX_BTN_PAGAR_COM_QRCODE}
    Clicar no botao                       ${PIX_PAGAR_QRCODE_COPIA_COLA}

Então visualizo a notificação de exclusão
    Verificar se elemento está visível    ${TXT_NAO_POSSUI_CHAVE_PIX}

Quando faço o pagamento via QR code com o limite estourado
    [Arguments]    ${qr_code}
    Realizar tentativa de pagamento de QR code sem valor    ${qr_code}    0
    ${Status_pgto}    Run Keyword And Return Status    Swipe para encontrar elemento    50    70    50    10    1000    ${PIX_REVISAO_ENVIAR_PIX}
    Run Keyword if    ${Status_pgto}    Concluir pagamento de QR code sem valor e refazer a transação        ${qr_code}    1

#### ENTÃO ###########################################################################################
Então sou redirecionado à tela home de Empréstimos FGTS
    Verificar se elemento está visível    ${PIX_BTN_ANTECIPAR_SAQUE_ANIVERSARIO}

E adiciono um contato com para excluir
    Quando clico no menu “Meus contatos Pix”
    Clicar no botao    ${PIX_BTN_CADASTRO_NOVO_CONTATO}
    Clicar no botao    ${BTN_CHAVE_PIX}
    Input Text  ${INPUT_CHAVE_PIX}    ${pix.chave_celular}
    Clicar no botao    ${BTN_CAD_CHAVE_PIX}
    Verificar se elemento está visível    ${PIX_TXTVIEW_CHAVE_CONTATO}
    Clicar no botao    ${PIX_BTN_TOP_VOLTAR}
    
Então o app deve habilitar o botão “Fazer Pix para esta chave aleatória”.
    Verificar se elemento está visível    ${PIX_BTN_FAZER_PIX_DEST}     

Então o app habilita o botão “Fazer Pix para este Celular”.
    Verificar se elemento está visível    ${PIX_BTN_FAZER_PIX_DEST} 
    
Então devo ser redirecionado à tela home de Cartões
    Verificar se elemento está visível    ${PIX_VIEW_SAQUE_CARTAO} 

Então é apresentado a tela Forma de pagamento, com as opções para a realização do pagamento do pix
    Ver Saldo disponível

Então é apresentado o saldo disponível da conta corrente   
    Ver Saldo disponível

Então sou redirecionado à tela Saldo da conta
    Clicar em Saldo e Cartão
    Ver saldo da Conta
 
Então é apresentado o texto: Primeiro, quanto você quer usar do saldo da conta? 
    [Arguments]    ${mensagem}
    Clicar em Saldo e Cartão
    Wait Until Element Is Visible                    ${PIX_VIEW_TITULO_USAR_SALDO_DA_CONTA}   
    Page Should Contain Text                         ${mensagem}
  
Então o app não apresenta o subtítulo Selecione como deseja pagar
    [Arguments]    ${mensagem}
    Ver a tela de pagamento
    Page Should Contain Text                         ${mensagem}

Então deve carregar a lista de favorecido com todos os seus cadastros
    Validar favorecidos                           
     
Então o app apresenta a tela Saldo mais limite insuficiente
    Verificar se elemento está visível               ${PIX_VIEW_PGTO_LIMITE_CARTAO_INSUFICIENTE} 

Então o botão Continuar deve ser habilitado e complete o restante no cartão de crédito
    Verificar se elemento está visível               ${PIX_VIEW_PGTO_SALDO_INSUFICIENTE} 
    
Então é cancelada a operação do saque e sou redirecionado à home do app
    Verificar se elemento está visível               ${PIX_VIEW_PGTO_SALDO_E_CARTAO} 

Então sou redirecionado à tela de Revisão
    Verificar se elemento está visível               ${PIX_TXT_TIPO_QR_CODE}

Então verifico à tela de Revisão
    Verificar se elemento está visível               ${PIX_TXT_TIPO_QR_CODE}

Então nenhuma ação é feita após o click
    Verificar se elemento está visível         ${PIX_VIEW_PGTO_SALDO_E_CARTAO} 

Então sou direcionado para tela de Revisão
    Wait Until Element Is Visible    ${PIX_TXT_REVISAO_PIX}

Então deve ser habilitado permitindo que o restante do valor seja pago no cartão de crédito
    Verificar se elemento está visível                    ${PIX_VIEW_DISPONIVEL_TRANSACAO_CARTAO}

Então o app apresenta o card com o subtítulo Cadastre e gerencie suas chaves Pix
    [Arguments]         ${mensagem}
    Log To Console      ${mensagem}
    Validar mensagem    ${mensagem}

Então o app redireciona a tela Minhas chaves
    Verificar se elemento está visível    ${PIX_VIEW_MINHAS_CHAVES_PIX}
    
Então as opções: Saldo da conta”, “cartão de crédito” Saldo + cartão devem estar desabilitada
    Verificar se elemento está visível    ${PIX_VIEW_PGTO_SALDO_INSUFICIENTE}
    Verificar se elemento está visível    ${PIX_VIEW_SALDO_CARTAO_INSUFICIENTE} 
    Verificar se elemento está visível    ${PIX_VIEW_LIMITE_CARTAO_INSUFICIENTE}    

Então são desabilitadas as opções relacionadas ao pagamento com cartão de crédito.
    Verificar se elemento está visível    ${PIX_VIEW_SALDO_CARTAO_INSUFICIENTE} 
    Verificar se elemento está visível    ${PIX_VIEW_LIMITE_CARTAO_INSUFICIENTE}   

Então é apresentado o texto Agora, o limite do seu cartão será utilizado para fazer um saque
    [Arguments]     ${elemento} 
    Verificar se elemento está visível        ${elemento}

Então o app apresenta a mensagem Não existem lançamentos
    [Arguments]             ${mensagem}
    Validar mensagem        ${mensagem}

Então o app apresenta o card Última transação sem nenhum dado a ser exibido
    [Arguments]             ${mensagem}
    Validar mensagem        ${mensagem}

Então sou redirecionado para tela Forma de pagamento
    Verificar se elemento está visível        ${PIX_VIEW_FORMA_DE_PAGAMENTO}
 
Então o app apresenta os dados: Nome do cliente e a chave cadastrada
    Verificar se elemento está visível    ${TXT_VIEW_NOME_CLIENTE}
    Verificar se elemento está visível    ${TXT_VIEW_MINHA_CHAVE}	 
 
Então o app apresenta a data e valor da última transação realizada
    Verificar se elemento está visível        ${PIX_MODAL_DATA_VALOR_TRANSACOES}   

Então o app apresenta o Extrato Pix com todas as transações realizadas 
    [Arguments]             ${mensagem}
    Wait Until Page Does Not Contain Element   ${PIX_BTN_TOKEN_LOADING}
    Validar mensagem        ${mensagem}
    
Entao deve exibir o alerta de limite nao disponivel
    Element Should Be Visible        ${TXT_NAO_ENCONTROU_CHAVE_PIX}

Então sou redirecionado à tela Tipo de chave
    Verificar se elemento está visível      ${PIX_TXT_VIEW_CHAVE_PIX}

Então vejo a lista de contatos cadastrados 
    Verificar se elemento está visível    ${PIX_VIEW_SEUS_CONTATOS}   

Então exibe a mensagem "Número inválido"
    Verificar se elemento está visível    ${PIX_VIEW_ERRO_ICON}
    Verificar se elemento está visível    ${PIX_MSG_ERRO_CPF_INVALIDO}

Então o app habilita o botão "Cadastrar chave".
    Element Should Be Enabled    ${PIX_BTN_CADASTRAR_CHAVE}
    
Então verifico o botão "Cadastrar chave" desabilitada
    Element Should Be Disabled    ${PIX_BTN_CADASTRAR_CHAVE}

Então o app apresenta o progressView no terceiro estágio.
    Verificar se elemento está visível    ${PIX_PROGRESSBAR_3_ESTAGIO}

Então o app apresenta o progressView no segundo estágio
    Verificar se elemento está visível    ${PIX_PROGRESSBAR_2_ESTAGIO}

Então o app apresenta as opções tipos de chaves Pix
    Verificar se elemento está visível    ${PIX_TXT_TIPO_CHAVE_CC} 
    Verificar se elemento está visível    ${PIX_TXT_TIPO_CHAVE}
    
Então o app apresenta o progressView no primeiro estágio
    Verificar se elemento está visível    ${PIX_PROGRESSBAR_1_ESTAGIO}   
    Então o app apresenta as opções tipos de chaves Pix

Então o app apresenta a tela com o botão "Cadastrar novo contato Pix"
    Verificar se elemento está visível    ${PIX_BTN_CADASTRO_NOVO_CONTATO}

Então o app apresenta os menus
    Verificar se elemento está visível    ${PIX_BTN_ENVIAR_PIX}
    Verificar se elemento está visível    ${PIX_BTN_RECEBER_PIX} 
    Verificar se elemento está visível    ${PIX_BTN_PAGAR_COM_QRCODE}
    Swipe rigth to element                ${PIX_TXT_VIEW_COPIA_COLA}
    Verificar se elemento está visível    ${PIX_TXT_VIEW_COPIA_COLA}  
    Swipe rigth to element                ${PIX_BTN_PIX_SAQUE_E_TROCO}
    Verificar se elemento está visível    ${PIX_BTN_PIX_SAQUE_E_TROCO}
    Swipe rigth to element                ${PIX_BTN_MEUS_CONTATOS}    
    Verificar se elemento está visível    ${PIX_BTN_MEUS_CONTATOS}
    Swipe rigth to element                ${PIX_BTN_MEUS_LIMITES_PIX}
    Verificar se elemento está visível    ${PIX_BTN_MEUS_LIMITES_PIX}    

Então é apresentado o texto descritivo do cartão de crédito
    Verificar se elemento está visível        ${PIX_VIEW_TXT_CARTAO_CREDITO}

Então é apresentada as labels: IOF, Juros, Custo Efetivo Total (CET) e Total a ser lançado na fatura
    Verificar se elemento está visível        ${PIX_VIEW_TXT_IOF} 
    Verificar se elemento está visível        ${PIX_VIEW_TXT_JUROS}   
    Verificar se elemento está visível        ${PIX_VIEW_TXT_CUSTO_EFETIVO}  
    Verificar se elemento está visível        ${PIX_VIEW_TXT_TOTAL_DEBITADO}  

Então a opção Cartão de crédito irá apresentar a mensagem Limite insuficiente
    Verificar se elemento está visível        ${PIX_VIEW_PGTO_LIMITE_CARTAO_INSUFICIENTE} 

Então visualizo somente a opção Cartão de crédito habilitada
    Verificar se elemento está visível        ${PIX_VIEW_PGTO_SALDO_INSUFICIENTE} 
    Verificar se elemento está visível        ${PIX_VIEW_SALDO_CARTAO_INSUFICIENTE}  
    Verificar se elemento está visível        ${PIX_VIEW_DISPONIVEL_TRANSACAO_CARTAO}

Então visualizo as opções Cartão de crédito e Saldo + Cartão habilitadas
    Verificar se elemento está visível        ${PIX_VIEW_DISPONIVEL_TRANSACAO_CARTAO} 
    Verificar se elemento está visível        ${PIX_VIEW_PGTO_SALDO_E_CARTAO} 

Então as opções Saldo da conta, Cartão de crédito e Saldo + Cartão estarão habilitadas
    Verificar se elemento está visível     ${PIX_VIEW_PGTO_SALDO}     
    Verificar se elemento está visível     ${PIX_VIEW_PGTO_SALDO_E_CARTAO}     
    Verificar se elemento está visível     ${PIX_VIEW_PGTO_CARTAO_CREDITO}   

Então a opção Saldo da conta estará habilitada  
    Verificar se elemento está visível     ${PIX_VIEW_PGTO_SALDO}  

Então deverá ser direcionado para tela de Enviar Pix
    Verificar se elemento está visível          ${PIX_TXT_VIEW_CONTATO_PIX}    

Então abrirá a tela de faixa noturna
    Verificar se elemento está visível         ${PIX_TITULO_FAIXA_NOTURNA}

Então deverá solicitar ativação do token
    Verificar se elemento está visível    ${PIX_LBL_SENHA}
    Adicionar senha Token
    Verificar se elemento está visível    ${LOGIN_BTN_VAMOS_COMECAR}

Então deverá solicitar senha eletrônica de seis números
    Verificar se elemento está visível    ${PIX_LBL_SENHA}    

Então é apresentado o texto Complete com o Cartão de Crédito 
    [Arguments]    ${mensagem}
    Page Should Contain Text                         ${mensagem}

Então Deverá habilitar o botão "Alterar horário noturno"
    Verificar se elemento está visível       ${PIX_BTN_ALTERAR_HORARIO_NOTURNO} 

Então devo visualizar a mensagem e seguir para a home                
    [Arguments]     ${mensagem}
    clicar no botao                            ${PIX_BTN_CONTINUAR}
    Sleep                                       time_=25 seconds
    Pular duda
    Abrir o card minhas informações

Então o app não permite que textos e caracteres especiais sejam inseridos
    Element Text Should Be    ${PIX_INPUT_CPF_CNPJ_DADOS_BANCARIO}    ${EMPTY}
    Element Text Should Be    ${PIX_INPUT_AGENCIA_DADOS_BANCARIO}     ${EMPTY}
    Element Text Should Be    ${PIX_INPUT_CONTA_DADOS_BANCARIO}       ${EMPTY}

Então não consigo selecionar uma data maior que 120 dias a partir da data atual
    Clicar no botao                                ${PIX_VIEW_CALENDARIO_AGENDAR}
    Repeat Keyword     4 times    Click Element    ${PIX_VIEW_SETA_PROXIMO_MES}
    Verificar se elemento está visível             ${PIX_VIEW_DIA_INVALIDO}
    Element Should Be Disabled                     ${PIX_VIEW_DIA_INVALIDO}

Então gero um QR Code dinâmico com sucesso
    [Arguments]                            ${mensagem}
    Swipe Up
    Clicar no botao                        ${PIX_BTN_FINALIZAR_GERAR_QRCODE}  
    Validar mensagem                       ${mensagem}
    Verificar se elemento está visível     ${PIX_BTN_COPIAR_QRCODE}
    Verificar se elemento está visível     ${PIX_BTN_COMPARTILHAR_QRCODE}

Então o app retorna a lista das instituições conforme a pesquisa realizada
    Verificar se elemento está visível    ${PIX_VIEW_BANCO_BMG}

Então não consigo selecionar uma data menor do que a atual
    Clicar no elemento            ${PIX_BTN_CALENDARIO_AGENDAMENTO}
    Validar data menor que atual desabilitada

Então gero um QR Code estático com sucesso
    [Arguments]                            ${mensagem}
    Clicar no botao                        ${PIX_BTN_FINALIZAR_GERAR_QRCODE}  
    Validar mensagem                       ${mensagem}
    Verificar se elemento está visível     ${PIX_BTN_COPIAR_QRCODE}
    Verificar se elemento está visível     ${PIX_BTN_COMPARTILHAR_QRCODE}

Entao verifico a chave nome do cliente e banco
    Então vejo a mensagem    ${mensagem.chave_pix_cadastrada_sucesso}
    Get Text    ${CHAVE_ALEATORIA}
    Get Text    ${SUAS_INFORMACOES}
    Get Text    ${INFORMACOES_BANCO}
    Clicar no botao    ${BTN_FECHAR_SOLIC_CHAVE_PIX_SUCESSO}
    Clicar no botao             ${PIX_VIEW_HOME_PIX}
    Clicar no botao    ${PIX_TXT_VIEW_VER_MINHAS_CHAVES_PIX}
    Quando excluo a chave aleatoria que adicionei em minhas chaves
    Verificar se elemento está visível    ${BTN_OK_ENTENDI_MINHAS_CHAVES}

Então sou redirecionado à tela "Minhas chaves"
    Verificar se elemento está visível    ${PIX_TXT_ESCOLHA_UMA_DAS_CHAVES}

Então devo visualizar a mensagem “Para continuar, você precisa escolher um valor acima de R$ 0,01”
    Verificar se elemento está visível        ${PIX_TXT_VIEW_ESCOLHER_VALOR_ACIMA}

Então devo visualizar a mensagem “Para continuar, você precisa escolher um valor abaixo de R$ 0,10"
    Clicar no botao                            ${PIX_VIEW_SALDO_DA_CONTA}
    Inserir texto                              ${PIX_VIEW_SALDO_DA_CONTA}         ${pix.valor_pix_maior_que_saldo}
    Verificar se elemento está visível         ${PIX_TXT_VIEW_ESCOLHER_VALOR_ABAIXO}

Então o botão Continuar permanece desabilitado
    Verificar se elemento está visível         ${PIX_BTN_SALDO_CONTA_CONTINUAR} 
    Element Should Be Disabled                 ${PIX_BTN_SALDO_CONTA_CONTINUAR}

Então o agendamento e feito com sucesso 
    Swipe para encontrar elemento     90    90    10      40     100    ${PIX_BTN_CONTINUAR_REVISAO}
    Swipe para encontrar elemento     90    90    10      40     100    ${PIX_REVISAO_ENVIAR_O_PIX}
    Validar token pix - SMS
    Verificar se elemento está visível	${PIX_TEXT_VIEW_PIX_AGENDADO_SUCESSO}

Então devo validar meu celular corretamente    
    [arguments]        ${token}   
    clicar no botao    ${ONBOARDING_BTN_ALTERAR_CELULAR}
    Wait Until Element Is Visible        ${CAD_TEXT_FONE}      
    clicar no botao                      ${ONBOARDING_BTN_CONTINUAR_CELULAR}
    token SMS                            ${token}  
    Verificar se elemento está visível   ${ONBOARDING_BTN_INICIAR_CADASTRO}

Então é apresentada a opção Cartão de Crédito bloqueado para seleção
    ${status}    Get Element Attribute    ${PIX_VIEW_PGTO_CARTAO_CREDITO}      attribute=clickable
    Should Be Equal      ${status}      false
     
Então sou redirecionado de volta à tela "Qual o valor que você quer receber?"
    Verificar se elemento está visível    ${PIX_MODAL_QUAL_VALOR_RECEBER}

Então devo visualizar a tela de informar o código do pix a ser pago
    Verificar se elemento está visível    ${PIX_TXT_COLE_CODIGO_PIX}

Então devo informar o código pix a ser pago
    [Arguments]                           ${qr_code}
    Inserir texto                         ${PIX_INPUT_QRCODE_COPIA_COLA}     ${qr_code}
    Clicar no botao                       ${PIX_BTN_CONTINUAR_VALIDACAO_CVV}
    Verificar se elemento está visível    ${PIX_TXT_VOCE_LEU_QRCODE}

Então ao finalizar o pix consigo visualizar o comprovante com os dados do agendamento
    Swipe up to element    ${PIX_REVISAO_ENVIAR_O_PIX}
    Clicar no botao    ${PIX_REVISAO_ENVIAR_O_PIX}
    Validar 3º fator com sucesso 
    Clicar no elemento                      ${PIX_TXT_VER_COMPROVANTE}
    Verificar se elemento está visível      ${PIX_VIEW_DADOS_AGENDAMENTO}

Então deverá apresentar a informação que "Já recebemos sua solicitação"
    [Arguments]                         ${mensagem}
    Adicionar senha Token
    Validar mensagem                    ${mensagem}
    Clicar no botao                     ${PIX_BTN_OK_ENTENDI}
    Alterar horario noturno pix         ${PIX_TXT_VIEW_NOTURNO_20h}
    Clicar no botao                     ${PIX_BTN_ALTERAR_HORARIO_NOTURNO}
    Adicionar senha Token           
    Validar mensagem                    ${mensagem}

Então apresenta o texto "A partir de agora, você não poderá mais usar a chave"
    Verificar se o texto está visível    ${mensagem.chave_pix_excluida_sucesso}

Então vejo o título da pagina Revisao
    Wait Until Element Is Visible              ${PIX_TITULO_REVISAO}    
    Verificar se elemento está visível         ${PIX_TITULO_REVISAO}
 
Então sou redirecionado à tela de Revisão Pix cartão de crédito
    Verificar se elemento está visível        ${PIX_BTN_REVISAO_CARTAO} 

Então visualizo a tela anterior para informar o código de QR Code
    Verificar se elemento está visível    ${PIX_TXT_COLE_CODIGO_PIX}

Então sou direcionado para a tela de sucesso
    Validar Token - SMS
    Wait Until Element Is Visible         ${BTN_FECHAR_UNICO_ENVIO_PIX}    ${TIMEOUT}
    Verificar se elemento está visível    ${BTN_FECHAR_UNICO_ENVIO_PIX}
    Verificar se elemento está visível    ${PIX_SOLICITACAO_PAG_SUCESSO}

Entao verifico o compartilhamento do comprovante
    Então sou direcionado para a tela de sucesso
    Então o app apresenta as informações do destinatário do pix
    Quando clico no botão Compartilhar comprovante

Então visualizo tela de sucesso do pix 
    Validar Token - SMS
    Sleep    6 
    Verificar se elemento está visível    ${BTN_FECHAR_UNICO_ENVIO_PIX}
    Verificar se elemento está visível    ${PIX_SOLICITACAO_PAG_SUCESSO}

Então sou redirecionado para a lista de contatos
    Verificar se elemento está visível    ${PIX_TXT_LISTA_CONTATOS}

Então visualizo a tela de pagamento pix realizado com sucesso
    Verificar se elemento está visível     ${PIX_TXT_VIEW_PIX_REALIZADO_SUCESSO}

Então sistema disponibiliza as opções de compartilhamento
   Verificar se elemento está visível      ${PIX_BTN_OPCAO_COMPARTILHAMENTO_BLUETOOTH}

Então a solicitação deve ser feita com sucesso
   [Arguments]		    				            ${valor_pix}
   Fazer pix passo a partir da insercao de valor	${valor_pix}

Então consigo realizar meu agendamento pix com sucesso
    Swipe Up to element                 ${PIX_BTN_CONTINUAR_REVISAO}
    Clicar no botao                     ${PIX_BTN_CONTINUAR_REVISAO}
    Swipe Up to element                 ${PIX_REVISAO_ENVIAR_O_PIX}
    Clicar no botao                     ${PIX_REVISAO_ENVIAR_O_PIX}
    Validar agendamento
    Sleep    10s
    Wait Until Page Does Not Contain Element    ${ESTAMOS_ENVIANDO_SEU_PIX}    timeout=${TIMEOUT}
    Verificar se elemento está visível	        ${PIX_TEXT_VIEW_PIX_AGENDADO_SUCESSO}

Então sou direcionado para a tela de sucesso com token SMS
    Validar Token - SMS 
    Verificar se elemento está visível    ${BTN_FECHAR_ENVIO_PIX}
    Verificar se elemento está visível     ${PIX_TXT_VIEW_PIX_REALIZADO_SUCESSO}

Então o app permite que seja cadastrada mais uma chave tipo Número de Celular
    Element Should Be Enabled    ${PIX_CHAVE_CELULAR}
Então o app permite que seja cadastrada mais uma chave tipo email
    Element Should Be Enabled        ${PIX_CHAVE_EMAIL}

Então o app apresenta as informações do destinatário do pix
    Verificar se elemento está visível    ${PIX_TXT_NOME_CHAVE_RESUMO_PIX}

Então é apresentado o texto “Solicitação de pagamento Pix foi realizada com sucesso”
  Verificar se elemento está visível com tempo de espera     ${PIX_TXT_VIEW_PIX_REALIZADO_SUCESSO}    60s

Então o app apresenta a tela com as informações
   Swipe para validar elemento     90    90    10      40     100	    ${PIX_BTN_COMPARTILHAR_COMPROVANTE}
   Verificar se elemento está visível	${PIX_TXT_DADOS_NOME_PAGADOR}
   Verificar se elemento está visível	${PIX_TXT_DADOS_CPF_FORMATADO}
   Verificar se elemento está visível	${PIX_TXT_INSTITUICAO}

Então é apresentado ao usuario as informações do comprovante de saque
   Verificar se elemento está visível	${PIX_TXT_COMPROVANTE_SAQUE_DATA_SOLICITACAO}
   Verificar se elemento está visível	${PIX_TXT_COMPROVANTE_SAQUE_VALOR_SAQUE}
   Verificar se elemento está visível	${PIX_TXT_COMPROVANTE_SAQUE_IOF}
   Verificar se elemento está visível   ${PIX_TXT_COMPROVANTE_SAQUE_TAXA}
   Verificar se elemento está visível   ${PIX_TXT_COMPROVANTE_SAQUE_CET} 
   Verificar se elemento está visível   ${PIX_TXT_COMPROVANTE_SAQUE_VALOR_OPERACAO}

Então é apresentado a tela Forma de pagamento
    Verificar se elemento está visível    ${PIX_MODAL_FORMA_PAGAMENTO} 

Então sou direcionado para tela do pix “Tipo de Qr Code”
    Verificar se elemento está visível		${PIX_TXT_TIPO_QR_CODE}
    
Então o app apresenta a(s) chave(s) vinculada(s) ao contato selecionado
    Verificar se elemento está visível    ${CHAVE_PIX_VINCULADA_CONTATO}
    
Então o app lista o(s) contato(s) encontrado(s) conforme a pesquisa realizada
    Clicar no botao                         ${PIX_BTN_ENVIAR_PIX}
    Verificar se elemento está visível      ${PIX_TXTVIEW_NOME_CONTATO}    
    
Então o app apresenta a saldo do cliente no formato “R$ X,XX”
    Verificar se elemento está visível      ${SALD0_CONTA_TELA_VALOR_PIX}
    ${saldo_conta_pix}=     Get Element Attribute    ${SALD0_CONTA_TELA_VALOR_PIX}    text
    Log To Console    ${saldo_conta_pix}
    
Então o app apresenta a tela “Um novo jeito de pagar e transferir”
    Verificar se elemento está visível    ${AJUDA_TELA_VALOR_PIX_PASSO_1}
    Element Should Contain Text    ${TXT_TELA_AJUDA_PIX_PASSO_01}       ${pix.mensagem.Texto_tela_ajuda_pix1}

Então o app apresenta a tela “É pra todo mundo!”
    Verificar se elemento está visível    ${AJUDA_TELA_VALOR_PIX_PASSO_2}
    Element Should Contain Text    ${TXT_TELA_AJUDA_PIX_PASSO_02}       ${pix.mensagem.Texto_tela_ajuda_pix2}

Então o app apresenta a tela “Como eu faço um Pix?”
    Verificar se elemento está visível    ${AJUDA_TELA_VALOR_PIX_PASSO_3}
    Element Should Contain Text    ${TXT_TELA_AJUDA_PIX_PASSO_03}    ${pix.mensagem.Texto_tela_ajuda_pix3}

Então sou direcionado ao fluxo de Cadastro de chave na tela "Tipo Chave"
    Verificar se elemento está visível      ${TELA_TIPO_CHAVE_PIX}
    
Então o app exibe as mensagens Você ainda não possui chaves em sua lista de contatos Pix
    Verificar se elemento está visível    ${TXT_NAO_POSSUI_CHAVE_PIX}
    Element Should Contain Text    ${TXT_NAO_POSSUI_CHAVE_PIX}    ${pix.mensagem.texto_tela_enviar_pix_vazio1}
    Verificar se elemento está visível    ${TXT_ADC_CONTATO_MANUALMENTE}
    Element Should Contain Text    ${TXT_ADC_CONTATO_MANUALMENTE}    ${pix.mensagem.texto_tela_enviar_pix_vazio2}

Então o app abre a câmera para a decodificação do qr code
    Verificar se elemento está visível    ${TXT_QR_CODE_CAM_LIGADA}

Então é apresentado no app a modal "Contato será excluído"
    Verificar se elemento está visível    ${TXT_CONTATO_SERA_EXCLUIDO}

Então o app habilita o botão para fazer o pix
    Clicar no botao                            ${PIX_BTN_ESTAO_CORRETAS}     
    Verificar se elemento está visível         ${PIX_BTN_VALOR_PIX}

Então o app apresenta a tela Minhas chaves vazia
    Clicar no botao                       ${PULAR_WALKTHROUGHT_SEM_CHAVES}
    Verificar se elemento está visível    ${TELA_MINHAS_CHAVES_VAZIA}

Então o app apresenta em qual banco se encontra a chave
    Verificar se elemento está visível    ${BANCO_APRESENTADO_CONTATO_CHAVE_PIX}

Então o app apresenta as mensagens “Não foi encontrada nenhuma chave Pix”
    Verificar se elemento está visível    ${TXT_NAO_ENCONTROU_CHAVE_PIX}
    Element Should Contain Text    ${TXT_NAO_ENCONTROU_CHAVE_PIX}    ${pix.mensagem.texto_nao_encontrou_chave_pix1}
    Element Should Contain Text    ${TXT_NAO_ENCONTROU_CHAVE_PIX}    ${pix.mensagem.texto_nao_encontrou_chave_pix2}

Então o app oculta o valor e apresenta a label Toque para mostrar
    Verificar se elemento está visível         ${TOQUE_MOSTRAR_SALDO_CONTA}

Então o app deve fechar a exibição do walkthrough
    Verificar se elemento está visível          ${BTN_AJUDA_TELA_VALOR_PIX}

Então vejo toggle "Salvar chave Pix nos contatos" habilitado por default
    Verificar se elemento está visível                ${PIX_TEXT_VIEW_SALVAR_CONTATOS}
    ${attribute_value} =    Get Element Attribute     ${PIX_TEXT_VIEW_SALVAR_CONTATOS}     attribute=checked
    Should Be Equal     ${attribute_value}     true

Então deverá demonstrar a data do agendamento dia como default
    Verificar se elemento está visível      ${DATA_AGENDAMENTO}
    ${apresentar_data_agendamento}=     Get Element Attribute    ${DATA_AGENDAMENTO}    text
    Element Should Contain Text    ${DATA_AGENDAMENTO}    ${apresentar_data_agendamento}

Então o app não permite que o valor ultrapasse 10 dígitos
    Verificar se elemento está visível    ${VALOR_INSERIDO_SUP_10DIGITOS}
    Element Should Not Contain Text    ${VALOR_INSERIDO_SUP_10DIGITOS}    R$ 1.234.567.890.11
    
Então o app realiza a soma entre os valores selecionados
    Verificar se elemento está visível    ${SOMA_VALORES_CAPSULAS}
    
Então deverá apresentar a data do agendamento na tela de revisão
    Verificar se elemento está visível    ${DATA_QUANDO_SERA_ENVIADO_PIX}
    ${data_agendada}=     Get Element Attribute    ${DATA_QUANDO_SERA_ENVIADO_PIX}    text
    Log To Console    ${data_agendada}
    ${data}=          Get Current Date    result_format=%d/%m/%Y        increment=1 day
    Log To Console    ${data}
    Should Be Equal    ${data_agendada}    ${data}

Então o app não apresenta a chave aleatória como uma opção de cadastro
    Page Should Not Contain Element    ${BTN_MINHA_CHAVE_ALEATORIA}

Então o app não apresenta a chave aleatória e CPF como uma opção de cadastro
    Page Should Not Contain Element    ${BTN_CAD_CHAVE_CPF}

Então quando acesso a outra conta vejo o registro no extrato
    Swipe Up to element                       ${PIX_REVISAO_MINHA_CONTA} 
    Clicar no botao                           ${PIX_REVISAO_MINHA_CONTA} 
    Verificar se elemento está visível    ${PIX_VIEW_PGTO_SALDO}
    Verificar se elemento está visível    ${ICONE_MENU_TELA_INICAL_HAMBURGUER}
    Clicar no botao    ${ICONE_MENU_TELA_INICAL_HAMBURGUER}
    Verificar se elemento está visível    ${MENU_LATERAL_VER_EXTRATO}
    Swipe Up to element    ${SAIR_DO_APLICATIVO}
    Clicar no botao        ${SAIR_DO_APLICATIVO}
    Dado que estou na home do pix sem duda    ${pix.cpf_recebedor}  ${pix.senha}
    Quando o cliente acessa o menu lateral
    Quando o cliente clica em extrato
    Verificar se elemento está visível    ${CONSULTA_RECEB_TRANSF_EXTRATO}
    Get Text    ${CONSULTA_RECEB_TRANSF_EXTRATO}

Então o botão "Continuar para pagador" não é habilitado
    Element Should Be Disabled    ${PIX_BTN_FORMA_PGTO}

Então o app apresenta os dados: “Nome do cliente” e a label “Chave não cadastrada”
    Verificar se elemento está visível    ${TXT_VIEW_NOME_CLIENTE}
    Verificar se elemento está visível    ${TXT_CAMPO_CHAVE_NAO_CADASTRADA} 

Então realizo o agendamento do PIX com sucesso
    Wait Until Element Is Visible           ${PIX_TXT_REVISAO_PIX}
    Swipe Up
    Clicar no botao                         ${PIX_REVISAO_ENVIAR_O_PIX}
    Adicionar senha Token
    Seguir para o token
    Inserir token SMS                       4
    Clicar no botao                         ${PIX_BTN_CONTINUAR_VALIDACAO_CVV}
    Adicionar senha Token
    Clicar no elemento                      ${PIX_TXT_VER_COMPROVANTE}
    Verificar se o texto está visível       ${pix.pix_agendado}
    Verificar se o texto está visível       ${pix.valor_pix_agendamento}
    ${ID_TRANSACAO}=    Get Text            ${PIX_TEXTVIEW_ID_TRANSACAO}
    ${ID_TRANSACAO}=    Set Global Variable    ${ID_TRANSACAO}
 
Então o app não realiza a exclusão da chave selecionada
    [Arguments]             ${mensagem}
    Validar mensagem        ${mensagem}

Então o app habilita a camera para a leitura de qr code
    Verificar se elemento está visível    ${TXT_QR_CODE_CAM_LIGADA}

Então o app permite que o usuário selecione se o número é uma chave CPF ou Celular
    Verificar se elemento está visível        ${PIX_BTN_CHAVE_CPF}
    Verificar se elemento está visível        ${PIX_BTN_CHAVE_CELULAR}

Então o app não permite que o login seja realizado
    Verificar se elemento está visível    ${SERVICO_INDISPONIVEL}

Então o envio não foi realizado
    [Arguments]    ${mensagem}
    Clicar no botao                       ${BTN_FECHAR_UNICO_ENVIO_PIX}
    Clicar no botao                       ${HOME_BTN_VER_EXTRATO}
     Validar mensagem com tempo de espera      ${mensagem}   160s
Então o app apresenta no extrato da conta corrente os valores que foram debitados referente ao Pix
    Clicar no botao    ${EXTRATO_ENVIO_PIX}
    Verificar se elemento está visível    ${TRANS_VALOR_PIX}
    Verificar se elemento está visível    ${TRANS_DATA_PIX}

Então o app não apresenta o botão "Cadastrar nova chave"
    Verificar se elemento não está visível    ${CADASTRAR_NOVA_CHAVE_MINHAS_CHAVES}

Então o app não permite que o cliente altere o valor do qr code
    Clicar no botao    ${INPUT_INSERIR_VALOR}
    Press Keycode    67
    Verificar se o texto está visível    ${mensagem.valor_inalteravel_qr_code}
    Verificar se elemento não está visível    ${CADASTRAR_NOVA_CHAVE_MINHAS_CHAVES} 

Então o app apresenta os valores conforme configurado em Meus Limites Pix.
    ${valor_max}=    Get text    ${PIX_MAX_TEXT_VIEW}
    ${valor_min}=    Get text    ${PIX_MIN_TEXT_VIEW}
    Log    ${valor_max}
    Should Contain    ${valor_max}    ${pix.limite_max}   
    Should Contain    ${valor_min}     ${pix.limite_min} 

#### E
E possuo 5 chaves ativas ou pendentes
    Verificar se elemento está visível    ${TXT_TIT_MINHAS_CHAVES}  

E sigo para a tela de revisão sem agendamento
    [Arguments]                    ${valor}
    Clicar no botao                ${BTN_CONFIRMAR_DADOS} 
    Adicionar valor pix            ${valor}
    clicar no botao                ${PIX_BTN_FORMA_PGTO}

E informo o valor do pix
    [Arguments]                    ${valor}
    Adicionar valor pix            ${valor}

Então não visualizo o toggle "Salvar chave Pix nos contatos"
    Page Should Not Contain Element            ${PIX_TEXT_VIEW_SALVAR_CONTATOS}

Entao a chave cadastrada e excluida
    Clicar no botao                                                 ${CHAVE_ALEATORIA}
    E clico no botão para excluir chave                              ${pix.senha}
    Então vejo a mensagem                                            ${mensagem.chave_pix_excluida_sucesso}
Entao excluo a chave cadastrada
    Clicar no botao                                                  ${CHAVE_ALEATORIA}
    E clico no botão para excluir chave                              ${pix.senha}
    Seguir para o token
    Inserir token SMS                                                4
    Clicar no botao                                                  ${TOKEN_BTN_CONTINUAR_SUCESSO}
    Adicionar senha                                                  ${pix.senha}
    Então vejo a mensagem                                            ${mensagem.chave_pix_excluida_sucesso}
    Clicar no botao                                                  ${PIX_BTN_CANCELAR_AGENDAMENTO_CONFIRM}
    Clicar no botao                                                  ${PIX_BTN_VOLTAR}
E clico no botão fechar
    Clicar no botao            ${PIX_BTN_TOP_FECHAR}

#### E
E ao clicar em "Alterar" no campo "Quando será enviado" devo retornar para a tela "Valor do pix"
    Clicar no botao                            ${PIX_BTN_ALTERAR_DATA_AGENDAMENTO}
    Sleep     5
    Verificar se elemento está visível         ${PIX_TXT_VALOR_DO_PIX}

E clico no botão "Alterar horário noturno"
    Clicar no botao        ${PIX_BTN_ALTERAR_HORARIO_NOTURNO}    

E deverá apresentar a informação que "Já recebemos sua solicitação" 
    Adicionar senha Token
    Verificar se elemento está visível    ${LOGIN_BTN_VAMOS_COMECAR}

E a opção de compartilhar a chave habilitada
    [Arguments]             ${mensagem}
    Validar mensagem                       ${mensagem}  
    Verificar se elemento está visível     ${TXT_VIEW_COMPARTILHAR_CHAVE}
    Element should be enabled              ${TXT_VIEW_COMPARTILHAR_CHAVE}

E clico no botão Cadastrar novo contato Pix
    Clicar no botao    ${PIX_BTN_CADASTRAR_NOVO_CONTATO_PIX}

E o texto: "Você ainda não cadastrou nenhum contato"
    [Arguments]    ${msg1}    ${msg2}
    Verificar se elemento está visível    ${PIX_TXT_CADASTRAR_NOVA_CHAVE}
    Verificar se elemento está visível    ${PIX_TXT_SEM_CADASTRO}
    Element Should Contain Text           ${PIX_TXT_CADASTRAR_NOVA_CHAVE}    ${msg1}
    Element Should Contain Text           ${PIX_TXT_SEM_CADASTRO}            ${msg2}

E horário padrão deve ser 20h
    Verificar se elemento está visível         ${PIX_TXT_VIEW_20h_PADRAO}    

E estou dentro da funcionalidade Faixa de horário noturna
    [Arguments]            ${cpf}      ${senha}    ${elemento}
    clicar no botao        ${LOGIN_BTN_SENHA_CARTAO}
    Pular duda
    Clicar no botao        ${PIX_VIEW_HOME_PIX}
    Clicar no botao        ${PIX_BTN_IR}
    Swipe para encontrar elemento   90    40    10      40     100    ${elemento}
    Clicar para alterar horario noturno

E clico no botão Continuar para revisão
    Sleep     5  
    Swipe para baixo

E clico no toggle Agendar pagamento
    Verificar se elemento está visível    ${PIX_MODAL_QUAL_VALOR_RECEBER}
    clicar no botao                       ${PIX_TOGGLE_AGENDAR_PAGAMENTO} 

E clico no botão Continuar
    Swipe up to element                     ${PIX_BTN_FORMA_PGTO}
    Verificar se elemento está visível      ${PIX_BTN_FORMA_PGTO}
    clicar no botao                         ${PIX_BTN_FORMA_PGTO}
 
E verifico a tela Forma de pagamento
    Ver a tela de pagamento

E clico no botão "Escolher forma de pagamento"
    sleep   5
    Clicar no botao    ${PIX_BTN_FORMA_PGTO}
 
E informo código o QR code estático - Copia e Cola
    [Arguments]                           ${qr_code}
    Inserir texto                         ${PIX_INPUT_QRCODE_COPIA_COLA}     ${qr_code}
    Clicar no botao                       ${PIX_BTN_CONTINUAR_VALIDACAO_CVV}
    Clicar no botao                       ${PIX_BTN_CONTINUAR_REVISAO_NEXT} 
 
E vejo o botão Ver minhas chaves
    [Arguments]         ${mensagem}
    Log To Console      ${mensagem}
    Validar mensagem    ${mensagem}

E clico no botão Ver minhas Chaves
    Swipe Up
    Clicar no botao    ${PIX_TXT_VIEW_VER_MINHAS_CHAVES_PIX}
    
E seleciono a opção Cartão de crédito
    Quando seleciono a opção Cartão de crédito

E preencho os dados do pagador 
    [Arguments]                    ${nome_pagador}    ${cpf_pagador}
    Incluir dados pagador pix      ${nome_pagador}    ${cpf_pagador}
    Clicar no botao                ${PIX_BTN_CHAVE_CADASTRADA}
 
E realizo o fluxo sem informar dados do pagador
    Clicar no botao    ${PIX_BTN_CONTINUAR_MINHAS_CHAVE}
    Clicar no botao    ${PIX_BTN_CHAVE_CADASTRADA}

E clico em "Editar"
    [Arguments]                           ${nome_pagador}    ${cpf_pagador}
    E preencho os dados do pagador        ${nome_pagador}    ${cpf_pagador}
    Clicar no botao                       ${PIX_BTN_EDITAR_CHAVE_RECEBER}

E clico em agendar o pagamento
    Clicar no botao              ${PIX_TOGGLE_AGENDAR_PAGAMENTO}
     
E a validação do Celular
    [Arguments]     ${cel} 
    Verificar se elemento está visível   ${ONBOARDING_INPUT_CELULAR}
    Input Text                           ${ONBOARDING_INPUT_CELULAR}    ${cel}
    clicar no botao                      ${ONBOARDING_CHECKBOX_POLITICA_PRIV}
    clicar no botao                      ${ONBOARDING_BTN_CONTINUAR_CELULAR}

E verifico a tela Revisão e clico no botão 
    [Arguments]     ${elemento} 
    Sleep     5
    Swipe para baixo
    Clicar no botao    ${elemento}

E clico no link do valor na tela de revisão
    [Arguments]                          ${nome_pagador}    ${cpf_pagador}
    E preencho os dados do pagador       ${nome_pagador}    ${cpf_pagador}
    Clicar no botao                      ${PIX_TXT_VALOR_QRCODE_GERADO}
E a chave é cadastrada com sucesso
    Então vejo a mensagem                                            ${mensagem.chave_pix_cadastrada_sucesso}

E sigo para a tela de revisão do agendamento com pix
    [Arguments]     ${valor_pix}
    Quando insiro o valor       ${valor_pix}
    Ver Saldo disponível
    E visualizo que o app apresenta o toggle Agendar pagamento desabilitado por default
    Ir para a tela de Revisão
    Então deverá apresentar a data do agendamento na tela de revisão

E sigo para ativar o token SMS
    Adicionar senha                      ${pix.senha}
    Seguir para o token
    Inserir token SMS                    4
    clicar no botao                      ${PIX_BTN_CONTINUAR_VALIDACAO_CVV}
    Adicionar senha                      ${pix.senha}
 
E vejo as informações do cliente "${nome_cliente}", "${info_cpf}", ${info_banco} e "${info_c_corrente}"
    sleep    2
    Verificar se o texto está visível     ${nome_cliente}
    Verificar se o texto está visível     ${info_cpf}
    Verificar se o texto está visível     ${info_banco}
    Verificar se o texto está visível     ${info_c_corrente}

E sigo para a tela de revisão
    Ir para a tela de Revisão

E clicar no botão "Alterar horário noturno
    Clicar no botao                          ${PIX_VIEW_FAIXA_HORARIO_NOTURNO}  
    Verificar se elemento está visível    ${PIX_TITULO_FAIXA_NOTURNA}
    ${STATUS}=    Run Keyword And Return Status    Element Should Be Visible    ${PIX_TXT_VIEW_20h_PADRAO}
            IF    '${STATUS}' == '${true}'
                Clicar no botao    ${PIX_TXT_VIEW_NOTURNO_22h}
            ELSE
                Clicar no botao    ${PIX_TXT_VIEW_NOTURNO_20h}
            END
    Swipe Up to element    ${PIX_BTN_ALTERAR_HORARIO_NOTURNO}
    Clicar no botao        ${PIX_BTN_ALTERAR_HORARIO_NOTURNO}

E informo um código do pix
    [Arguments]                                   ${qr_code}
    Quando seleciono a opção pagar com QR code
    Inserir texto                                 ${PIX_INPUT_QRCODE_COPIA_COLA}     ${qr_code}
    Clicar no botao                               ${PIX_BTN_CONTINUAR_VALIDACAO_CVV}   

E acesso o meu extrato
    Abrir a tela de extrato Pix

E informo uma chave pix
    Quando verifico a label "Selecione a chave para enviar"
 

E informo uma chave pix confirmando esta chave 
    [Arguments]                                   ${chave_pix}
    Clicar no botao                               ${PIX_BTN_ENVIAR_PIX}
    Inserir texto                                 ${PIX_INPUT_DESTIN}    ${chave_pix}
    Clicar no botao                               ${PIX_BTN_FAZER_PIX_DEST}
    Clicar no botao        ${BTN_CONFIRMAR_DADOS}

E insiro uma chave pix
    [Arguments]                                   ${chave_pix}
    Clicar no botao                               ${PIX_BTN_ENVIAR_PIX}
    Inserir texto                                 ${PIX_INPUT_DESTIN}    ${chave_pix}

E informo um valor válido selecionando a forma de pagamento
    [Arguments]                                   ${valor_pix}  
    Então o app apresenta os valores R$ 20, 40, 50, 100, 150, 200 e o botão Outro valor
    E clico no ícone do “olho”
    Então o app oculta o valor e apresenta a label Toque para mostrar   
    Inserir texto                                 ${PIX_BTN_VALOR_PIX}     ${valor_pix}    
    Swipe Up to element    ${PIX_BTN_FORMA_PGTO}
    Clicar no elemento                            ${PIX_BTN_FORMA_PGTO}
    Então vejo o título da pagina Revisao
    Swipe Up to element    ${PIX_REVISAO_ENVIAR_PIX}
    Clicar no botao        ${PIX_REVISAO_ENVIAR_PIX}    
    
E continuo para a revisão do pagamento com o saldo  
    [Arguments]        ${elemento}
    Swipe Up to element    ${elemento}
    Clicar no botao        ${elemento}

E continuo para a revisão do pagamento com cartao
    Swipe para encontrar elemento     90    90    10      40     100      ${PIX_BTN_CONTINUAR_PARA_REVISAO}  
    Swipe para encontrar elemento     90    90    10      40     100      ${PIX_BTN_FAZER_SAQUE_ENVIAR_PIX}
 
E seleciono a data na qual ele deve ser feito
    Clicar no botao      ${PIX_VIEW_CALENDARIO_AGENDAR}
    Repeat Keyword       2 times    Click Element    ${PIX_VIEW_SETA_PROXIMO_MES}
    sleep     2
    Clicar no botao          ${PIX_CALENDARIO_DIA_15}
    Clicar no botao          ${PIX_BTN_SELECIONAR_DATA}
    Swipe Up to element      ${PIX_BTN_CONTINUAR_REVISAO}
    Clicar no botao          ${PIX_BTN_CONTINUAR_REVISAO}

E seleciono o contato pix com a chave Agencia e Conta cadastrado 
    Clicar no botao                ${CONTATO_PARA_QUEM_FAZER_PIX}
    Clicar no botao	               ${PIX_TEXT_VIEW_CHAVE_AGENCIA_CONTA}
 
E o envio e rejeitado e o estorno feito
    [Arguments]                               ${mensagem}
    Swipe Up to element                       ${PIX_REVISAO_MINHA_CONTA} 
    Clicar no botao                           ${PIX_REVISAO_MINHA_CONTA} 
    Clicar no botao							  ${HOME_BTN_VER_EXTRATO}
    Validar mensagem com tempo de espera      ${mensagem}   160s

E clico na seta de voltar
    Clicar no botao    ${PIX_BTN_VOLTAR_PARA_FORMA_PAGAMENTO}
    
E clico no ícone do qr code
    Clicar no botao    ${BTN_QR_CODE_TELA_ENVIAR_PARA}
    
E toquei no icone do lapis
    Clicar no botao    ${BTN_ICONE_LAPIS}

E toquei no icone da lixeira
    Clicar no botao    ${BTN_ICONE_LIXEIRA}

E o botão "Cadastrar nova chave
    Verificar se elemento está visível    ${CADASTRAR_NOVA_CHAVE_MINHAS_CHAVES}

E visualizo que a chave é apresentada como CPF
    [Arguments]    ${cpf_formatado}
    Sleep    5
    Element Should Contain Text    ${PIX_INPUT_DESTIN}    ${cpf_formatado}

E clico no ícone do “olho”
    Clicar no botao                         ${TOQUE_MOSTRAR_SALDO_CONTA}
    Verificar se elemento está visível      ${BTN_OCULTAR_SALDO}
    Clicar no botao                         ${BTN_OCULTAR_SALDO}
 
E clico no link “Pular”
    Verificar se elemento está visível    ${BTN_PULAR_AJUDA}
    Clicar no botao                       ${BTN_PULAR_AJUDA}

E realizo o agendamento do pix 
    Wait Until Element Is Visible           ${PIX_TXT_REVISAO_PIX}
    Swipe up to element                     ${PIX_REVISAO_ENVIAR_O_PIX}
    Clicar no botao                         ${PIX_REVISAO_ENVIAR_O_PIX}   
    Adicionar senha Token
    Seguir para o token
    Inserir token SMS                       4
    Clicar no botao                         ${PIX_BTN_CONTINUAR_VALIDACAO_CVV}
    Clicar no botao                         ${PIX_REVISAO_ENVIAR_O_PIX}
    Adicionar senha Token
    
E cadastrei um novo contato pix
    Clicar no botao    ${BTN_CAD_NOVO_CONTATO_PIX}
    Clicar no botao    ${PIX_BTN_TIPO_CHAVE_CHAVE}
    Input Text  ${INPUT_CHAVE_PIX}    ${pix.chave_celular}
    Clicar no botao    ${BTN_CAD_CHAVE_PIX}
    Verificar se elemento está visível    ${PIX_TXTVIEW_CHAVE_CONTATO}

E entrei dentro do contato com duas chave pix
    Clicar no botao    ${CONTATO_CHAVE_DUPLA}

E cadastrei mais de uma chave pix do mesmo contato
    Clicar no botao    ${BTN_CAD_NOVO_CONTATO_PIX}
    Clicar no botao    ${PIX_BTN_TIPO_CHAVE_CHAVE}
    Input Text  ${INPUT_CHAVE_PIX}    ${pix.cpf_jayla}
    Clicar no botao    ${BTN_CAD_CHAVE_PIX}
    Clicar no botao    ${BTN_OK_CONTINUAR}
    
E insiro o valor a ser enviado
    Clicar no botao    ${INPUT_INSERIR_VALOR}
    Press Keycode    8
    Press Keycode    9
    Press Keycode    10
    Press Keycode    11
    Press Keycode    12
    Press Keycode    13
    Press Keycode    14
    Press Keycode    15
    Press Keycode    16
    Press Keycode    7
    Press Keycode    8
    
E Retorno para a home
    Sleep   3s
    Clicar no botao                         ${PIX_BTN_TOP_VOLTAR}    
    Clicar no botao                         ${BTN_FECHAR_ENVIO_PIX}
    
E selecionei um contato pix
    Clicar no botao                         ${CONTATO_SALVO}
    Verificar se elemento está visível      ${LABEL_SELEC_CHAVE_ENVIAR}
    Clicar no botao                         ${CHAVE_CONTATO_SALVO}

E informo a chave E-mail para cadastro      
    [Arguments]            ${email}             
    Clicar no botao                         ${PIX_CADASTRAR_CHAVE} 
    Clicar no botao                         ${PIX_CADASTRAR_NOVA_CHAVE_EMAIL}            
    Inserir texto                           ${PIX_INPUT_CHAVE_PIX}                  ${email} 
    Clicar no botao                         ${PIX_BTN_CONTINUAR_REVISAO_NEXT}
    Então visualizo a mensagem              ${mensagem.email_invalido}

E informo a outra chave Email para cadastro
    [Arguments]                             ${email}
    Clear Text                              ${PIX_INPUT_CHAVE_PIX} 
    Inserir texto                           ${PIX_INPUT_CHAVE_PIX}                  ${email} 
    Clicar no botao                         ${PIX_BTN_CONTINUAR_REVISAO_NEXT}
    
E informo a chave celular para cadastro                      
    ${celular}   FakerLibrary.Numerify    3199%%%%%%%                 
    Clicar no botao                         ${PIX_CADASTRAR_CHAVE} 
    Clicar no botao                         ${BTN_CAD_CHAVE_CELULAR}            
    Inserir texto                           ${INPUT_CAD_CHAVE_CELULAR}                  ${celular} 
    Clicar no botao                         ${PIX_BTN_CONTINUAR_REVISAO_NEXT}    
 
E informo a chave E-mail aleatorio para cadastro                                    
    Clicar no botao                         ${PIX_CADASTRAR_NOVA_CHAVE_EMAIL}   
    ${email}                                FakerLibrary.email         
    Inserir texto                           ${PIX_INPUT_CHAVE_PIX}                  ${email} 
    Clicar no botao                         ${PIX_BTN_CONTINUAR_REVISAO_NEXT}

E informo a chave celular aleatoria para cadastro
    Clicar no botao                         ${PIX_CADASTRAR_CHAVE}
    Clicar no botao                         ${BTN_CAD_CHAVE_CELULAR}
    ${gerar_numero}=    Numerify    text=######
    ${numero}=    Set Variable    11999${gerar_numero}
    Log To Console    ${numero}
    Inserir texto                           ${INPUT_CAD_CHAVE_CELULAR}                  ${numero}
    Clicar no botao                         ${PIX_BTN_CONTINUAR_PARA_REVISAO}
    Clicar no botao                         ${PIX_CONFIRMAR_CADASTRO}
    Inserir senha                           ${pix.senha}
    ${numero_formatado}     Set Variable        +55${numero}
    Log To Console    ${numero_formatado}
    Cadastrar chave pix do utilizando token via base de dados   ${numero_formatado}
    
E informo a chave CPF para cadastro                      
    [Arguments]            ${cpf}          
    Clicar no botao                         ${PIX_CADASTRAR_CHAVE}
    Clicar no botao                         ${BTN_CAD_CHAVE_CPF}            
    Clicar no botao                         ${PIX_BTN_PCONFIRMAR_CADASTRO}
    
E clico para confirmar cadastro
    Clicar no botao                         ${PIX_CONFIRMAR_CADASTRO}  

E insiro o codigo SMS
    [Arguments]        ${codigo}
    Adicionar senha Token
    Wait Until Element Is Visible            ${LOGIN_INPUT_SMS1}    ${TIMEOUT}
    Repeat Keyword                           6    Input Text Into Current Element      ${codigo}
    Clicar no botao                          ${PIX_BTN_CONTINUAR_REVISAO_NEXT}

E realizo o agendamento pix retornando para home
    Wait Until Element Is Visible           ${PIX_TXT_REVISAO_PIX}
    Clicar no botao                         ${PIX_REVISAO_ENVIAR_O_PIX}
    Adicionar senha Token
    Seguir para o token
    Inserir token SMS                       4
    Clicar no botao                         ${PIX_BTN_CONTINUAR_VALIDACAO_CVV}
    Clicar no botao                         ${PIX_REVISAO_ENVIAR_O_PIX}
    Adicionar senha Token
    Clicar no elemento                      ${PIX_TXT_VER_COMPROVANTE}
    Verificar se o texto está visível       ${pix.pix_agendado}
    Verificar se o texto está visível       ${pix.valor_pix_agendamento}
    ${ID_TRANSACAO}=    Get Text            ${PIX_TEXTVIEW_ID_TRANSACAO}
    ${ID_TRANSACAO}=    Set Global Variable    ${ID_TRANSACAO}
    Clicar no botao                         ${PIX_BTN_TOP_VOLTAR}
    Clicar no botao                         ${BTN_FECHAR_ENVIO_PIX}

E seleciono o pagamento que agendei
    [Arguments]    ${dias}
    Swipe Up to element    ${PIX_CARD_MINHA_CONTA}
    Clicar no botao        ${PIX_CARD_MINHA_CONTA}
    Quando o cliente acessa o menu lateral
    Quando o cliente clica em extrato   
    Filtrar extrato por Período      ${dias}
    Filtra por mais recentes
    Clicar no elemento               ${EXTRATO_BTN_FUTURO}
    Verificar se elemento está visível       ${PIX_VIEW_LANCAMENTOS}

E abro o extrato na aba futuro
    [Arguments]    ${dias}
    Clicar no botao                          ${HOME_BTN_VER_EXTRATO}
    Filtrar extrato por Período              ${dias}
    Filtra por mais recentes
    Clicar no elemento                       ${EXTRATO_BTN_FUTURO}
    Verificar se elemento está visível       ${PIX_VIEW_LANCAMENTOS}
Então confirmo o cadastro
    [Arguments]            ${senha} 
    Adicionar senha                       ${senha}     
    Sleep    6                                                  
    Clicar no botao                       ${PIX_BTN_CONTINUAR_REVISAO_NEXT}
 
E devo visualizar a mensagem  
    [Arguments]     ${mensagem}
    Verificar se o texto está visível           ${mensagem}  

E verifico o alerta de campo obrigatorio
    Wait Until Element Is Visible    ${PIX_CONTAINER}                                   
    Element Should Be Visible        ${PIX_CONTAINER} 
E vejo a mensagem
    [Arguments]     ${mensagem}
    Swipe up
    Verificar se o texto está visível           ${mensagem}   

E vejo a mensagem no comprovante
    [Arguments]     ${mensagem}
    Quando clico no botão "Ver comprovante"
    Swipe up
    Verificar se o texto está visível           ${mensagem}        

E clico no botão para excluir chave
    [Arguments]               ${senha}
    Clicar no elemento        ${PIX_VIEWGROUP_EXCLUIR_CHAVE}
	Clicar no botao           ${PIX_BTN_PCONFIRMAR_EXCLUSAO}
    Inserir senha             ${senha}
 
E visualizo que o app apresenta o toggle Agendar pagamento desabilitado por default
    Verificar se elemento está visível    ${PIX_TOGGLE_AGENDAR_PAGAMENTO}

E clico na toggle do agendamento
    Clicar no botao    ${PIX_TOGGLE_AGENDAR_PAGAMENTO}

Então consigo clicar para compartilhar comprovante
    Clicar no botao              ${EXTRATO_PAGAMENTO_PIX}
    Swipe Up to element          ${BTN_COMPARTILHAR_COMPROVANTE}  
    Element Should Be Enabled    ${BTN_COMPARTILHAR_COMPROVANTE}  

E visualizo os botões "Cadastrar chave Pix" e "Deixar pra depois"
    Verificar se elemento está visível    ${BTN_CADASTRAR_CHAVE_PIX}
    Verificar se elemento está visível    ${BTN_DEIXAR_PRA_DEPOIS}

E informa um código do pix
    [Arguments]                                   ${qr_code}
    Clicar no botao                               ${PIX_PAGAR_QRCODE_COPIA_COLA}
    Inserir texto                                 ${PIX_INPUT_QRCODE_COPIA_COLA}     ${qr_code}
    Clicar no botao                               ${PIX_BTN_CONTINUAR_VALIDACAO_CVV}     
 
E insiro a chave "${chave_destinatario}"
    sleep    5
    Verificar se elemento está visível        ${INPUT_INSERIR_PIX_DESTINATARIO}
    IF       '${chave_destinatario}' == 'CNPJ válido com formatação'
                  Inserir texto       ${INPUT_INSERIR_PIX_DESTINATARIO}      ${pix.chave_cnpj_com_formatacao}    
    ELSE IF  '${chave_destinatario}' == 'CNPJ válido sem formatação'
                  Inserir texto       ${INPUT_INSERIR_PIX_DESTINATARIO}      ${pix.chave_cnpj_sem_formatacao}  
    ELSE IF  '${chave_destinatario}' == 'celular'
                  Inserir texto       ${INPUT_INSERIR_PIX_DESTINATARIO}      ${pix.celular_valido}    
    ELSE IF  '${chave_destinatario}' == 'E-mail'
                  Inserir texto       ${INPUT_INSERIR_PIX_DESTINATARIO}      ${pix.chave_email_valido}    
    END    

E a opção de compartilhar a chave desabilitada
    Clicar no botao                       ${DUDA_PIX_BTN_COMPARTILHAR_CHAVE_PIX}
    Verificar se elemento está visível    ${TXT_CAMPO_CHAVE_NAO_CADASTRADA}

E realizo cadastro email com sucesso 
    Clicar no botao                         ${PIX_CADASTRAR_CHAVE} 
    Clicar no botao                         ${PIX_CADASTRAR_NOVA_CHAVE_EMAIL}   
    ${email}=    Set Variable               brenop.freitas@rarolabs.com.br    
    Set Global Variable                     ${email}    
    Inserir texto                           ${PIX_INPUT_CHAVE_PIX}                  ${email} 
    Clicar no botao                         ${PIX_BTN_CONTINUAR_REVISAO_NEXT}
    Clicar no botao                         ${PIX_BTN_CONTINUAR_REVISAO_NEXT}
    Inserir senha                           ${pix.senha}
    Cadastrar chave pix do utilizando token via base de dados    ${email}

E realizo o cadastro da chave celular com sucesso
    Clicar no botao                         ${PIX_CADASTRAR_CHAVE}
    Clicar no botao                         ${BTN_CAD_CHAVE_CELULAR}
    ${gerar_numero}=    Numerify    text=######
    ${numero}=    Set Variable    11999${gerar_numero}
    Log To Console    ${numero}
    Inserir texto                           ${INPUT_CAD_CHAVE_CELULAR}                  ${numero}
    Clicar no botao                         ${PIX_BTN_CONTINUAR_PARA_REVISAO}
    Clicar no botao                         ${PIX_CONFIRMAR_CADASTRO}
    Inserir senha                           ${pix.senha}
    ${numero_formatado}     Set Variable        +55${numero}
    Log To Console    ${numero_formatado}
    Cadastrar chave pix do utilizando token via base de dados   ${numero_formatado}

E realizo o cadastro da chave celular com sucesso token
    Clicar no botao                         ${PIX_CADASTRAR_CHAVE}
    Clicar no botao                         ${BTN_CAD_CHAVE_CELULAR}
    ${gerar_numero}=    Numerify    text=######
    ${numero}=    Set Variable    11999${gerar_numero}
    Log To Console    ${numero}
    Inserir texto                           ${INPUT_CAD_CHAVE_CELULAR}                  ${numero}
    Clicar no botao                         ${PIX_BTN_CONTINUAR_PARA_REVISAO}
    Clicar no botao                         ${PIX_CONFIRMAR_CADASTRO}
    Inserir senha                           ${pix.senha}
    Seguir para o token
    Inserir token SMS                        4
    Clicar no botao                         ${PIX_BTN_CONTINUAR_VALIDACAO_CVV}    
    Inserir senha                           ${pix.senha}
    ${numero_formatado}     Set Variable        +55${numero}
    Log To Console    ${numero_formatado}
    Cadastrar chave pix do utilizando token via base de dados   ${numero_formatado}

E realizo o cadastro de uma chave pix do tipo e-mail com sucesso  
    Clicar no botao                         ${PIX_CADASTRAR_CHAVE} 
    Clicar no botao                         ${PIX_CADASTRAR_NOVA_CHAVE_EMAIL}   
    ${email}=    Set Variable               brenin.freitas@rarolabs.com.br    
    Set Global Variable                     ${email}    
    Inserir texto                           ${PIX_INPUT_CHAVE_PIX}                  ${email} 
    Clicar no botao                         ${PIX_BTN_CONTINUAR_REVISAO_NEXT}
    Clicar no botao                         ${PIX_BTN_CONTINUAR_REVISAO_NEXT}
    Inserir senha                           ${pix.senha}
    Seguir para o token
    Inserir token SMS                        4
    Clicar no botao                         ${PIX_BTN_CONTINUAR_VALIDACAO_CVV}    
    Inserir senha                           ${pix.senha}
    Cadastrar chave pix do utilizando token via base de dados    ${email}

Quando realizo o cadastro de mais de uma chave pix do tipo celular
    Clicar no botao                         ${PULAR_WALKTHROUGHT_SEM_CHAVES} 
    Clicar no botao                         ${PIX_CADASTRAR_CHAVE}
    Clicar no botao                         ${BTN_CAD_CHAVE_CELULAR}
    ${gerar_numero}=    Numerify    text=######
    ${numero}=    Set Variable    11999${gerar_numero}
    Log To Console    ${numero}
    Inserir texto                           ${INPUT_CAD_CHAVE_CELULAR}                  ${numero}
    Clicar no botao                         ${PIX_BTN_CONTINUAR_PARA_REVISAO}
    Clicar no botao                         ${PIX_CONFIRMAR_CADASTRO}
    Inserir senha                           ${pix.senha}
    ${numero_formatado}     Set Variable        +55${numero}
    Log To Console    ${numero_formatado}
    Cadastrar chave pix do utilizando token via base de dados   ${numero_formatado}

Quando realizo o cadastro de mais de uma chave pix do tipo email
    Clicar no botao                         ${PIX_CADASTRAR_CHAVE}
    Clicar no botao                         ${PIX_CADASTRAR_NOVA_CHAVE_EMAIL}
    ${email}                                FakerLibrary.email
    Set Global Variable                     ${email}
    Inserir texto                           ${PIX_INPUT_CHAVE_PIX}                  ${email}
    Clicar no botao                         ${PIX_BTN_CONTINUAR_REVISAO_NEXT}
    Clicar no botao                         ${PIX_BTN_CONTINUAR_REVISAO_NEXT}
    Inserir senha                           ${pix.senha}
    Wait Until Element Is Visible           ${LOGIN_INPUT_SMS1}
    Cadastrar chave pix do utilizando token via base de dados    ${email}

Quando realizo a exclusão da chave e-mail cadastrada
    Abrir home do pix após exclusão de chave
    E clico no botão Ver minhas Chaves
    Clicar no botao                        ${MINHAS_CHAVES_CHAVE_EMAIL_ATIVA}
    E clico no botão para excluir chave    ${pix.senha}

Quando clico nas cápsulas de valores
    Clicar no botao    ${VALOR_CAPSULA_PIX_20}
    Clicar no botao    ${VALOR_CAPSULA_PIX_40}
    Clicar no botao    ${VALOR_CAPSULA_PIX_50}
    Clicar no botao    ${VALOR_CAPSULA_PIX_100}
    Clicar no botao    ${VALOR_CAPSULA_PIX_150}
    Clicar no botao    ${VALOR_CAPSULA_PIX_200}
    Clicar no botao    ${VALOR_CAPSULA_PIX_OUTRO_VALOR}
    Press Keycode    8

E envio o pix
    Swipe para baixo
    Clicar no botao    ${PIX_REVISAO_ENVIAR_PIX}

E informo o código do QR code dinâmico
    Clicar no elemento                    ${PIX_INPUT_QRCODE_COPIA_COLA}  
    Press Keycode 		279               # preciona Ctrl+V para colar o conteúdo   
    Clicar no botao                       ${AJUDA_VALOR_PIX}
    Clicar no botao                       ${VOLTAR_AJUDA_PIX}
    Clicar no botao                       ${PIX_BTN_CONTINUAR_VALIDACAO_CVV}
    Clicar no botao                       ${PIX_BTN_CONTINUAR_REVISAO_NEXT}
    Clicar no botao                       ${PIX_BTN_CONTINUAR_REVISAO} 

E confirmo o pagamento
    Sleep    2
    Swipe Up to element        ${PIX_REVISAO_ENVIAR_PIX}
    Clicar no botao            ${PIX_REVISAO_ENVIAR_PIX}

E faço o login com outra conta
    [Arguments]    ${cpf}    ${senha}
    Logar novamente no app e ativar o Token SMS   ${cpf}    ${senha}
    Clicar no botao             ${PIX_VIEW_HOME_PIX}
   
# ENTÃO ######################################
Então não vejo mais o agendamento na tela do extrato
    [Arguments]     ${text}
    Filtrar extrato por Período                ${EXTRATO_PERIODO_120DIAS}
    Filtra por mais recentes
    Clicar no elemento                         ${EXTRATO_BTN_FUTURO}
    Page Should Not Contain Text               ${text}

Então consigo visualizar o comprovante do meu PIX com os dados do agendamento
    Clicar no botao                         ${PIX_VIEW_LANCAMENTOS}     
    Verificar se elemento está visível      ${PIX_TXT_VIEW_COMPROVANTE_DADOS_AGENDAMENTO} 
	Verificar se elemento está visível      ${PIX_TXT_VIEW_COMPROVANTE_AGENDADA}

Então não devo conseguir seguir para o próximo fluxo
    Wait Until Page Contains Element         ${PIX_BTN_FORMA_PGTO}
    Element Should Be Disabled               ${PIX_BTN_FORMA_PGTO}

Então o app redireciona para a tela "Comprovante"
    Verificar se elemento está visível    ${PIX_TXT_COMPROVANTE_DADOS_PAGAMENTO}

Então sou redirecionado a tela de “Comprovante”
    Verificar se elemento está visível    ${PIX_TXT_TELA_COMPROVANTE}

Então sou direcionado para tela do pix “Enviar PIX”
    Verificar se elemento está visível    ${PIX_TITLE_TELA_ENVIAR_PIX}

Então o app apresenta os valores R$ 20, 40, 50, 100, 150, 200 e o botão Outro valor
    Wait Until Element Is Visible    ${VALOR_CAPSULA_PIX_20}    ${TIMEOUT}
    Element Should Be Visible        ${VALOR_CAPSULA_PIX_20}
    Element Should Be Visible        ${VALOR_CAPSULA_PIX_40}
    Element Should Be Visible        ${VALOR_CAPSULA_PIX_50}
    Element Should Be Visible        ${VALOR_CAPSULA_PIX_100}
    Element Should Be Visible        ${VALOR_CAPSULA_PIX_150}
    Element Should Be Visible        ${VALOR_CAPSULA_PIX_200}
    Element Should Be Visible        ${VALOR_CAPSULA_PIX_OUTRO_VALOR}

Então não consigo seguir com o envio do pix
    Entao visualizo o container 
    
Então visualizo que a chave é apresentada como CNPJ
    [Arguments]    ${cnpj_formatado}
    Sleep    5
    Element Should Contain Text    ${PIX_INPUT_DESTIN}    ${cnpj_formatado}
             
Então o app exibe a tela de valor, permitindo sua alteração
    Clicar no botao    ${PIX_BTN_CONTINUAR_REVISAO_NEXT}
    Inserir texto    ${INPUT_INSERIR_VALOR}    150,00
    
Então o app habilita o botão "Continuar para revisão"
    Wait Until Page Contains Element             ${PIX_BTN_CONTINUAR_REVISAO}
    Element Should Be Visible                    ${PIX_BTN_CONTINUAR_REVISAO}

E visualizo a tela de pagamento pix realizado com sucesso
    Verificar se elemento está visível     ${PIX_TXT_VIEW_PIX_REALIZADO_SUCESSO}

E efetivo o pagamento de QR Code Pix Saque e Pix Troco
    Swipe Up to element                               ${PIX_REVISAO_ENVIAR_PIX}
    Clicar no botao                                   ${PIX_REVISAO_ENVIAR_PIX}
    Verificar se elemento está visível                ${PIX_SOLICITACAO_PAG_SUCESSO}
    Swipe Up to element                               ${PIX_REVISAO_MINHA_CONTA} 
    Clicar no botao                                   ${PIX_REVISAO_MINHA_CONTA}      
    Clicar no botao                                   ${PIX_VIEW_HOME_PIX}

E seleciono meu agendamento na tela de extrato
    Quando acesso a tela do extrato para validar o agendamento
    Então vejo os dados do agendamento                ${pix.valor_pix_agendamento}
    E cancelo o agendamento
E acessei a tela de pix saque e troco
    Swipe rigth to element     ${PIX_BTN_PIX_SAQUE_E_TROCO}
    Clicar no botao            ${PIX_BTN_PIX_SAQUE_E_TROCO}
    Clicar no botao            ${BTN_PULAR_TUTORIAL_PIX_SAQUE_TROCO}
    Clicar no botao            ${PIX_BTN_PIX_COPIA_COLA}

E inseri o QR Code para pagar
    Verificar se elemento está visível    ${INPUT_COPIA_COLA}
    Input Text         ${INPUT_COPIA_COLA}    ${pix.qr_code_sem_valor_valido}
    Clicar no botao    ${BTN_CONTINUAR}
    Clicar no botao    ${BTN_CONTINUAR_PARA_ESSE_VALOR}

Quando excluo o contato com apenas uma chave cadastrada
    Clicar no botao    ${CONTATO_PARA_QUEM_FAZER_PIX}
    Clicar no botao    ${BTN_ICONE_LAPIS}
    Clicar no botao    ${BTN_ICONE_LIXEIRA}
    Verificar se elemento está visível    ${TXT_CONTATO_SERA_EXCLUIDO}
    Clicar no botao    ${BTN_APAGAR_CHAVE_CONTATO_PIX}
    Adicionar senha                      ${pix.senha}

Então vejo os dados do agendamento
    [Arguments]            ${valor}
    Sleep    4
    ${VALOR_PIX}=        Get Text                   id=br.com.bancobmg.bancodigital.qa:id/textViewValueCommomPix
    ${VALOR_PIX}=        Set Global Variable        ${VALOR_PIX}
    Clicar no elemento                              id=br.com.bancobmg.bancodigital.qa:id/textViewValueCommomPix
    Verificar se o texto está visível               ${ID_TRANSACAO}

Então apresenta as opções "E-mail", "Número de celular", "Chave aleatória" e "CNPJ"
    Clicar no botao                         ${PULAR_WALKTHROUGHT_SEM_CHAVES}    
    Clicar no botao    ${CAD_NOVA_CHAVE_PIX}
    Verificar se elemento está visível    ${BTN_CAD_CHAVE_EMAIL}
    Verificar se elemento está visível    ${BTN_CAD_CHAVE_CELULAR_CONTA_PJ}
    Verificar se elemento está visível    ${BTN_CAD_CHAVE_ALEATORIA}
    Verificar se elemento está visível    ${BTN_CAD_CNPJ}

E visualizo se a opcao CPF esta oculta
    Clicar no botao        ${PIX_CADASTRAR_CHAVE}
    Então o app não apresenta a chave aleatória e CPF como uma opção de cadastro
    Clicar no botao         ${PIX_BTN_VOLTAR}    
E visualizo se a opcao Aleatoria esta oculta
    Clicar no botao        ${PIX_CADASTRAR_CHAVE}
    Então o app não apresenta a chave aleatória como uma opção de cadastro
    Clicar no botao         ${PIX_BTN_VOLTAR}    

Entao cadastro uma chave CPF
     FOR    ${INDEX}    IN RANGE    1    16
        ${STATUS}=    Run Keyword And Return Status    Element Should Be Visible   ${CHAVE_ALEATORIA}
        IF    '${STATUS}' == '${true}'
            Entao excluo a chave cadastrada
            E informo a chave CPF para cadastro                              ${pix.e2e_ct08}
            Adicionar senha                                                  ${pix.senha}
            E a chave é cadastrada com sucesso
            E vejo as informações do cliente "Camila Mendes", "CPF: ***.659.758-**", "318 - Banco Bmg S.A" e "Conta-corrente: 11185443-0"
            Swipe Up
            Clicar no elemento        ${PIX_VIEWGROUP_CADASTRAR_NOVA_CHAVE}
            E visualizo se a opcao CPF esta oculta
            Entao a chave cadastrada e excluida
            BREAK
        ELSE
            E informo a chave CPF para cadastro                              ${pix.e2e_ct08}
            E sigo para ativar o token SMS
            E a chave é cadastrada com sucesso
            E vejo as informações do cliente "Camila Mendes", "CPF: ***.659.758-**", "318 - Banco Bmg S.A" e "Conta-corrente: 11185443-0"
            Swipe Up
            Clicar no elemento        ${PIX_VIEWGROUP_CADASTRAR_NOVA_CHAVE}
            E visualizo se a opcao CPF esta oculta
            Entao a chave cadastrada e excluida
            BREAK
        END
    END
    IF    ${INDEX}>=15    Fail    Elemento Não encontrado.


Entao cadastro uma chave Aleatoria
     FOR    ${INDEX}    IN RANGE    1    16
        ${STATUS}=    Run Keyword And Return Status    Element Should Be Visible   ${CHAVE_ALEATORIA}
        IF    '${STATUS}' == '${true}'
            Entao excluo a chave cadastrada
            E adiciono uma chave aleatoria
            Swipe Up
            Clicar no elemento        ${PIX_VIEWGROUP_CADASTRAR_NOVA_CHAVE}
            E visualizo se a opcao aleatoria esta oculta
            Entao a chave cadastrada e excluida
            BREAK
        ELSE
            E adiciono uma chave aleatoria em minhas chaves
            Swipe Up
            Clicar no elemento        ${PIX_VIEWGROUP_CADASTRAR_NOVA_CHAVE}
            E visualizo se a opcao aleatoria esta oculta
            Entao a chave cadastrada e excluida
            BREAK
        END
    END
    IF    ${INDEX}>=15    Fail    Elemento Não encontrado.
E visualizo se a opcao Numero de celular esta presente
    Clicar no botao        ${PIX_CADASTRAR_CHAVE}
    Então o app permite que seja cadastrada mais uma chave tipo Número de Celular
    Clicar no botao         ${PIX_BTN_VOLTAR}    
Entao cadastro uma chave Celular
     FOR    ${INDEX}    IN RANGE    1    16
        ${STATUS}=    Run Keyword And Return Status    Element Should Be Visible   ${CHAVE_ALEATORIA}
        IF    '${STATUS}' == '${true}'
            Entao excluo a chave cadastrada
            E realizo o cadastro da chave celular com sucesso  
            Swipe Up
            Clicar no elemento        ${PIX_VIEWGROUP_CADASTRAR_NOVA_CHAVE}
            E visualizo se a opcao Numero de celular esta presente
            Entao a chave cadastrada e excluida
            BREAK
        ELSE
            E realizo o cadastro da chave celular com sucesso token
            Swipe Up
            Clicar no elemento        ${PIX_VIEWGROUP_CADASTRAR_NOVA_CHAVE}
            E visualizo se a opcao Numero de celular esta presente
            Entao a chave cadastrada e excluida
            BREAK
        END
    END
    IF    ${INDEX}>=15    Fail    Elemento Não encontrado.

E visualizo se a opcao Numero de email esta presente
    Clicar no botao        ${PIX_CADASTRAR_CHAVE}
    Então o app permite que seja cadastrada mais uma chave tipo Número de Celular
    Clicar no botao         ${PIX_BTN_VOLTAR}    

Entao cadastro uma chave Email
     FOR    ${INDEX}    IN RANGE    1    16
        ${STATUS}=    Run Keyword And Return Status    Element Should Be Visible   ${CHAVE_ALEATORIA}
        IF    '${STATUS}' == '${true}'
            Entao excluo a chave cadastrada
            E realizo cadastro email com sucesso   
            Swipe Up
            Clicar no elemento        ${PIX_VIEWGROUP_CADASTRAR_NOVA_CHAVE}
            E visualizo se a opcao Numero de email esta presente
            Entao a chave cadastrada e excluida
            BREAK
        ELSE
            E realizo o cadastro de uma chave pix do tipo e-mail com sucesso
            Swipe Up
            Clicar no elemento        ${PIX_VIEWGROUP_CADASTRAR_NOVA_CHAVE}
            E visualizo se a opcao Numero de email esta presente
            Entao a chave cadastrada e excluida
            BREAK
        END
    END
    IF    ${INDEX}>=15    Fail    Elemento Não encontrado.

E o cliente informa a senha eletronica incorreta
    Adicionar senha                                                   ${pix.senha_errada}
    Então vejo a mensagem de senha incorreta                          ${mensagem.senha_invalida}
    Clicar no botao                                                   ${PIX_CHAVES_ALERTA_ERRO} 

Entao o cadastro da chave nao e finalizado com sucesso
    E informo a chave E-mail aleatorio para cadastro
    E clico para confirmar cadastro
    E insiro o codigo SMS                                             ${pix.token_sms_incorreto}
    Entao visualizo o container 

Entao visualizo o container 
    Wait Until Page Contains Element                                  ${PIX_CONTAINER_TITULO}
    Element Should Be Visible                                         ${PIX_CONTAINER_TITULO}      