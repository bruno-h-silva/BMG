*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
${DUDA_TEXTVIEW_SEGURANCA}                    xpath=//android.widget.TextView[contains(@text,"Segurança nos seus empréstimos, aqui no Bmg você tem! 😉")]
${DUDA_TEXTVIEW_O_SEGURO_PRESTAMISTA}         xpath=//android.widget.TextView[contains(@text,"O Seguro Prestamista é uma proteção que você pode contratar junto com um empréstimo, para garantir que as parcelas do empréstimo sejam pagas em caso de imprevistos.")]
${DUDA_TEXTVIEW_MAIS_SEGURANCA_PARA_FAMILIA}    xpath=//android.widget.TextView[contains(@text,"Mais segurança e tranquilidade para você e sua família")]
