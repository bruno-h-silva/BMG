import re

class string_utils:
    def extrair_digitos_nao_numericos_do_cpf(self,cpf):
        digitos = re.findall(r'\d', cpf)
        return ''.join(digitos)
    

    def validar_cpf(self,cpf):
        cpf_numerico = self.extrair_digitos_nao_numericos_do_cpf(cpf)
        print(cpf_numerico)

        # Verifica se o cpf tem 11 digitos
        if len(cpf_numerico) != 11:
            print('cpf tem uma quantidade de digitos diferente de 11')
            return False
        
        # Verifica se todos os digitos sao iguais
        if len(set(cpf_numerico)) == 1:
            print('cpf tem todos os digitos iguais')
            return False
        return True
        






        

