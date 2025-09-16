*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
${DUDA_BTN_MEU_BMG}                      xpath=//android.widget.TextView[@text='Meu Bmg']
${DUDA_BTN_CORINTHIANS}                  xpath=//android.widget.TextView[@text='Corinthians']
${DUDA_BTN_VASCO}                        xpath=//android.widget.TextView[@text='Vasco']
${DUDA_BTN_GALO}                         xpath=//android.widget.TextView[@text='Galo']
${DUDA_BTN_VOZAO}                        xpath=//android.widget.TextView[@text='Vozão']
${DUDA_BTN_MENU_INICIAL}                 xpath=//android.widget.TextView[@text='Menu inicial']
${DUDA_BTN_FINALIZAR_BENEFICIOS}         xpath=//android.widget.TextView[@text='Finalizar']
${DUDA_BTN_SOBRE_PLANOS}                 xpath=//android.widget.TextView[@text='Ver mais sobre os Planos']
${DUDA_TXT_PAGE_BENEFICIOS}              id=${prefixo_qa}/benefitPlansTextView