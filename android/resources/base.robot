*** Settings ***
Library     BuiltIn
Library     Collections
Library     String
Library     AppiumLibrary
Library     RequestsLibrary
Library     Screenshot
Library     OperatingSystem
Library     DateTime
Library     FakerLibrary    locale=pt_BR
Library     pabot.PabotLib
Library     utils/commands_utils.py
Library     utils/string_utils.py
Library     utils/date_utils.py
Library     utils/sql_conection.py
Library     utils/send_test_result.py
Library     utils/appium_lib_extensions.py


Resource    hooks.robot
Resource    config.robot
Resource    ../../api/boletos/apis_boletos.robot

#### Steps #####
Resource    ../steps/login.robot
Resource    ../steps/seguranca.robot
Resource    ../steps/menu_core.robot
Resource    ../steps/cartao.robot
Resource    ../steps/onboarding.robot
Resource    ../steps/minha_conta.robot
Resource    ../steps/pix.robot
Resource    ../steps/transferencia.robot
Resource    ../steps/duda.robot
Resource    ../steps/home.robot
Resource    ../steps/extrato.robot
Resource    ../steps/boletos.robot
Resource    ../steps/duda_deslogada.robot
Resource    ../steps/pagamentos.robot
Resource    ../steps/pjotinha.robot
Resource    ../steps/recarga_celular.robot
Resource    ../steps/divide_conta.robot
Resource    ../steps/fatura.robot

#### Pages #####
Resource    ../pages/seguranca.robot
Resource    ../pages/menu_core.robot
Resource    ../pages/onboarding.robot
Resource    ../pages/login.robot
Resource    ../pages/minha_conta.robot
Resource    ../pages/cartao.robot
Resource    ../pages/pix.robot
Resource    ../pages/transferencia.robot
Resource    ../pages/extrato.robot
Resource    ../pages/boletos.robot
Resource    ../pages/home.robot
Resource    ../pages/duda_logada/desconto_farmacia.robot
Resource    ../pages/duda_logada/duda_logada.robot
Resource    ../pages/duda_logada/pix.robot
Resource    ../pages/duda_logada/emprestimos.robot
Resource    ../pages/duda_logada/transbordo.robot
Resource    ../pages/duda_logada/cartoes.robot
Resource    ../pages/duda_logada/debito_automatico.robot
Resource    ../pages/duda_logada/fatura.robot
Resource    ../pages/duda_logada/investir.robot
Resource    ../pages/duda_logada/prefixados.robot
Resource    ../pages/duda_logada/token.robot
Resource    ../pages/duda_logada/poupa_pra_mim.robot
Resource    ../pages/duda_logada/deposito.robot
Resource    ../pages/duda_logada/conta_especialista.robot
Resource    ../pages/duda_logada/tarifas.robot
Resource    ../pages/duda_logada/seguros.robot
Resource    ../pages/duda_logada/encerramento_conta.robot
Resource    ../pages/duda_logada/saque.robot
Resource    ../pages/duda_logada/cartao_futebol_feminino.robot
Resource    ../pages/duda_logada/recuperar_senha.robot
Resource    ../pages/duda_logada/respeita_as_mina.robot
Resource    ../pages/duda_logada/suporte_tecnico.robot
Resource    ../pages/duda_logada/biometria.robot
Resource    ../pages/duda_logada/agendamentos.robot
Resource    ../pages/duda_logada/plano_beneficios.robot
Resource    ../pages/duda_logada/corinthians.robot
Resource    ../pages/duda_logada/pagar_contas.robot
Resource    ../pages/duda_logada/ver_opcoes.robot
Resource    ../pages/duda_logada/BMG_chip.robot
Resource    ../pages/duda_logada/menu_inicial.robot
Resource    ../pages/duda_deslogada.robot
Resource    ../pages/pagamentos.robot
Resource    ../pages/duda_logada/auxilios.robot
Resource    ../pages/duda_logada/conta_poupanca.robot
Resource    ../pages/duda_logada/alterar_renda.robot
Resource    ../pages/duda_logada/maquininha_bmg_granito.robot
Resource    ../pages/duda_logada/conta_digital.robot
Resource    ../pages/duda_logada/tag_pedagio.robot
Resource    ../pages/duda_logada/promocao_sextou_times.robot
Resource    ../pages/duda_logada/ver_comprovantes.robot
Resource    ../pages/duda_logada/limites_cartoes.robot
Resource    ../pages/recarga_celular.robot
Resource    ../pages/pjotinha.robot
Resource    ../pages/divide_conta.robot


Variables   test_data/${ENV}.yaml

###CRIAR ESTE ARQUIVO E COLOCAR SUAS VARIAVEIS DE CONFIG, EX: UDID, BS_USER_NAME, DEVICE_NAME, ETC.
Resource    variables.robot
