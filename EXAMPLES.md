# 📚 Exemplos Completos - DocLatam

Este guia contém exemplos práticos e detalhados para cada funcionalidade da DocLatam.

## 📑 Índice

- [Brasil 🇧🇷](#-brasil)
- [Argentina 🇦🇷](#-argentina)
- [México 🇲🇽](#-méxico)
- [Chile 🇨🇱](#-chile)
- [Outros Países](#-outros-países)
- [Integrações](#-integrações)
- [Casos de Uso Avançados](#-casos-de-uso-avançados)

---

## 🇧🇷 Brasil

### CPF (Cadastro de Pessoas Físicas)

```python
from doclatam.br import CPF

# ===== VALIDAÇÃO =====
CPF.validate("123.456.789-09")  # True
CPF.validate("12345678909")     # True (aceita sem formatação)
CPF.validate("000.000.000-00")  # False (sequência inválida)
CPF.validate("111.111.111-11")  # False (dígitos repetidos)

# ===== FORMATAÇÃO =====
CPF.format("12345678909")           # "123.456.789-09"
CPF.format("abc 123.456.789-09")    # "123.456.789-09" (remove lixo)
CPF.format("123 456 789 09")        # "123.456.789-09"

# ===== GERAÇÃO =====
cpf_aleatorio = CPF.generate()      # "275.531.252-10"
cpf_sem_formato = CPF.generate(formatted=False)  # "27553125210"

# ===== METADADOS =====
metadata = CPF.get_metadata("123.456.789-09")
print(metadata)
# {
#     'fiscal_region': 'São Paulo',
#     'type': 'PF'
# }

# Regiões fiscais por dígito:
# 0 - Rio Grande do Sul
# 1 - Distrito Federal, Goiás, Mato Grosso, Mato Grosso do Sul, Tocantins
# 2 - Pará, Amazonas, Acre, Amapá, Rondônia, Roraima
# 3 - Ceará, Maranhão, Piauí
# 4 - Pernambuco, Rio Grande do Norte, Paraíba, Alagoas
# 5 - Bahia, Sergipe
# 6 - Minas Gerais
# 7 - Rio de Janeiro, Espírito Santo
# 8 - São Paulo
# 9 - Paraná, Santa Catarina
```

### CNPJ (Cadastro Nacional da Pessoa Jurídica)

```python
from doclatam.br import CNPJ

# ===== VALIDAÇÃO =====
CNPJ.validate("11.222.333/0001-81")  # True
CNPJ.validate("11222333000181")      # True
CNPJ.validate("00.000.000/0000-00")  # False

# ===== FORMATAÇÃO =====
CNPJ.format("11222333000181")  # "11.222.333/0001-81"

# ===== GERAÇÃO =====
cnpj = CNPJ.generate()  # "11.222.333/0001-81"

# ===== METADADOS =====
metadata = CNPJ.get_metadata("11.222.333/0001-81")
print(metadata)
# {
#     'type': 'PJ',
#     'branch': '0001'  # Filial
# }
```

### PIS/PASEP

```python
from doclatam.br import PIS

# Validação
PIS.validate("120.4567.890-1")  # True
PIS.validate("12045678901")     # True

# Formatação
PIS.format("12045678901")  # "120.4567.890-1"

# Geração
pis = PIS.generate()  # "120.4567.890-1"
```

### CNH (Carteira Nacional de Habilitação)

```python
from doclatam.br import CNH

# Validação
CNH.validate("12345678901")  # True

# Geração
cnh = CNH.generate()  # "12345678901"
```

### Título de Eleitor

```python
from doclatam.br import TituloEleitor

# Validação
TituloEleitor.validate("1234 5678 9012")  # True

# Formatação
TituloEleitor.format("123456789012")  # "1234 5678 9012"

# Geração
titulo = TituloEleitor.generate()
```

### Placa Mercosul

```python
from doclatam.br import PlacaMercosul

# Validação
PlacaMercosul.validate("ABC1D23")  # True (padrão Mercosul)
PlacaMercosul.validate("ABC-1234")  # True (padrão antigo)

# Formatação
PlacaMercosul.format("abc1d23")  # "ABC1D23"

# Geração
placa = PlacaMercosul.generate()  # "ABC1D23"

# Conversão de placa antiga para Mercosul
PlacaMercosul.convert_to_mercosul("ABC-1234")  # "ABC1A34"
```

### Exemplo Completo - Sistema de Cadastro Brasil

```python
from doclatam.br import CPF, CNPJ, CNH, PlacaMercosul
from pydantic import BaseModel, validator

class PessoaFisica(BaseModel):
    nome: str
    cpf: str
    cnh: str | None = None
    
    @validator('cpf')
    def validar_cpf(cls, v):
        if not CPF.validate(v):
            raise ValueError('CPF inválido')
        return CPF.format(v)
    
    @validator('cnh')
    def validar_cnh(cls, v):
        if v and not CNH.validate(v):
            raise ValueError('CNH inválida')
        return v

class PessoaJuridica(BaseModel):
    razao_social: str
    cnpj: str
    
    @validator('cnpj')
    def validar_cnpj(cls, v):
        if not CNPJ.validate(v):
            raise ValueError('CNPJ inválido')
        return CNPJ.format(v)

class Veiculo(BaseModel):
    placa: str
    proprietario_cpf: str
    
    @validator('placa')
    def validar_placa(cls, v):
        if not PlacaMercosul.validate(v):
            raise ValueError('Placa inválida')
        return PlacaMercosul.format(v)

# Uso
pessoa = PessoaFisica(
    nome="João Silva",
    cpf="12345678909",
    cnh="12345678901"
)
print(f"CPF formatado: {pessoa.cpf}")  # "123.456.789-09"

empresa = PessoaJuridica(
    razao_social="Empresa XYZ Ltda",
    cnpj="11222333000181"
)
print(f"CNPJ formatado: {empresa.cnpj}")  # "11.222.333/0001-81"
```

---

## 🇦🇷 Argentina

### DNI (Documento Nacional de Identidad)

```python
from doclatam.ar import DNI

# Validação
DNI.validate("12345678")  # True
DNI.validate("12.345.678")  # True

# Formatação
DNI.format("12345678")  # "12.345.678"

# Geração
dni = DNI.generate()  # "12.345.678"
```

### CUIT/CUIL

```python
from doclatam.ar import CUIT, CUIL

# ===== VALIDAÇÃO =====
CUIT.validate("20-12345678-6")  # True
CUIT.validate("20123456786")    # True

# ===== FORMATAÇÃO =====
CUIT.format("20123456786")  # "20-12345678-6"

# ===== GERAÇÃO =====
cuit = CUIT.generate()  # "20-12345678-6"

# ===== METADADOS =====
metadata = CUIT.get_metadata("20-12345678-6")
print(metadata)
# {
#     'entity_type': 'natural',  # Pessoa física
#     'gender': 'M'  # Masculino
# }

# Prefixos CUIT:
# 20 - Pessoa física masculina
# 27 - Pessoa física feminina
# 23 - Pessoa física (outros)
# 30 - Pessoa jurídica
# 33 - Entidade pública

# CUIL funciona da mesma forma
cuil = CUIL.generate()
```

### Exemplo Completo - Sistema Argentino

```python
from doclatam.ar import DNI, CUIT
from datetime import datetime

class RegistroArgentino:
    def __init__(self, dni: str, cuit: str):
        if not DNI.validate(dni):
            raise ValueError("DNI inválido")
        if not CUIT.validate(cuit):
            raise ValueError("CUIT inválido")
        
        self.dni = DNI.format(dni)
        self.cuit = CUIT.format(cuit)
        self.metadata = CUIT.get_metadata(cuit)
    
    def __repr__(self):
        return f"Registro(DNI={self.dni}, CUIT={self.cuit}, Tipo={self.metadata['entity_type']})"

# Uso
registro = RegistroArgentino("12345678", "20123456786")
print(registro)
# Registro(DNI=12.345.678, CUIT=20-12345678-6, Tipo=natural)
```

---

## 🇲🇽 México

### CURP (Clave Única de Registro de Población)

```python
from doclatam.mx import CURP

# ===== VALIDAÇÃO =====
CURP.validate("ABCD901231HDFXYZ09")  # True
CURP.validate("ABCD 901231 HDFXYZ 09")  # True (aceita espaços)

# ===== FORMATAÇÃO =====
CURP.format("abcd901231hdfxyz09")  # "ABCD901231HDFXYZ09"

# ===== GERAÇÃO =====
curp = CURP.generate()  # "ABCD901231HDFXYZ09"

# ===== METADADOS (Muito Rico!) =====
metadata = CURP.get_metadata("ABCD901231HDFXYZ09")
print(metadata)
# {
#     'birth_date': '1990-12-31',
#     'gender': 'H',  # Hombre (M = Mujer)
#     'state': 'Hidalgo',
#     'entity_type': 'natural'
# }

# Estados por código:
# AS - Aguascalientes
# BC - Baja California
# BS - Baja California Sur
# CC - Campeche
# CL - Coahuila
# CM - Colima
# CS - Chiapas
# CH - Chihuahua
# DF - Ciudad de México
# DG - Durango
# GT - Guanajuato
# GR - Guerrero
# HG - Hidalgo
# JC - Jalisco
# MC - México
# MN - Michoacán
# MS - Morelos
# NT - Nayarit
# NL - Nuevo León
# OC - Oaxaca
# PL - Puebla
# QT - Querétaro
# QR - Quintana Roo
# SP - San Luis Potosí
# SL - Sinaloa
# SR - Sonora
# TC - Tabasco
# TS - Tamaulipas
# TL - Tlaxcala
# VZ - Veracruz
# YN - Yucatán
# ZS - Zacatecas
# NE - Nacido en el Extranjero
```

### RFC (Registro Federal de Contribuyentes)

```python
from doclatam.mx import RFC

# Validação
RFC.validate("ABC123456XYZ")  # True
RFC.validate("ABC123456")     # True (pessoa física)

# Formatação
RFC.format("abc123456xyz")  # "ABC123456XYZ"

# Geração
rfc_pf = RFC.generate(tipo='fisica')     # Pessoa física
rfc_pj = RFC.generate(tipo='moral')      # Pessoa jurídica
```

### Exemplo Completo - Sistema Mexicano

```python
from doclatam.mx import CURP, RFC
from datetime import datetime

class CidadaoMexicano:
    def __init__(self, curp: str, rfc: str = None):
        if not CURP.validate(curp):
            raise ValueError("CURP inválido")
        
        self.curp = CURP.format(curp)
        self.metadata = CURP.get_metadata(curp)
        
        # Calcular idade
        nascimento = datetime.strptime(self.metadata['birth_date'], '%Y-%m-%d')
        hoje = datetime.now()
        self.idade = hoje.year - nascimento.year
        
        if rfc:
            if not RFC.validate(rfc):
                raise ValueError("RFC inválido")
            self.rfc = RFC.format(rfc)
        else:
            self.rfc = None
    
    def info(self):
        return {
            'curp': self.curp,
            'rfc': self.rfc,
            'nascimento': self.metadata['birth_date'],
            'idade': self.idade,
            'genero': 'Masculino' if self.metadata['gender'] == 'H' else 'Feminino',
            'estado': self.metadata['state']
        }

# Uso
cidadao = CidadaoMexicano("ABCD901231HDFXYZ09", "ABC123456XYZ")
print(cidadao.info())
# {
#     'curp': 'ABCD901231HDFXYZ09',
#     'rfc': 'ABC123456XYZ',
#     'nascimento': '1990-12-31',
#     'idade': 34,
#     'genero': 'Masculino',
#     'estado': 'Hidalgo'
# }
```

---

## 🇨🇱 Chile

### RUT (Rol Único Tributario)

```python
from doclatam.cl import RUT

# ===== VALIDAÇÃO =====
RUT.validate("12.345.678-K")  # True
RUT.validate("12345678k")     # True (case insensitive)
RUT.validate("12.345.678-5")  # True (dígito numérico)

# ===== FORMATAÇÃO =====
RUT.format("12345678k")  # "12.345.678-K"
RUT.format("12345678-5")  # "12.345.678-5"

# ===== GERAÇÃO =====
rut = RUT.generate()  # "12.345.678-K"

# O dígito verificador pode ser 0-9 ou K
```

---

## 🌎 Outros Países

### Uruguai 🇺🇾

```python
from doclatam.uy import CI, PlacaMercosul

# CI (Cédula de Identidad)
CI.validate("1.234.567-8")  # True
ci = CI.generate()

# Placa Mercosul
PlacaMercosul.validate("ABC1234")  # True
```

### Paraguai 🇵🇾

```python
from doclatam.py import RUC, CIC, PlacaMercosul

# RUC
RUC.validate("12345678-9")  # True
ruc = RUC.generate()

# CIC
CIC.validate("1234567")  # True
cic = CIC.generate()

# Placa Mercosul
PlacaMercosul.validate("ABCD123")  # True
```

### Peru 🇵🇪

```python
from doclatam.pe import DNI, RUC

# DNI
DNI.validate("12345678")  # True
dni = DNI.generate()

# RUC
RUC.validate("12345678901")  # True
ruc = RUC.generate()
```

---

## 🔌 Integrações

### FastAPI + Pydantic

```python
from fastapi import FastAPI, HTTPException
from pydantic import BaseModel, ValidationError
from doclatam.integrations.pydantic import CPF, CNPJ, CURP
from typing import Optional

app = FastAPI(title="API Multi-País")

class UsuarioBrasil(BaseModel):
    nome: str
    cpf: CPF
    cnpj: Optional[CNPJ] = None

class UsuarioMexico(BaseModel):
    nombre: str
    curp: CURP

@app.post("/usuarios/brasil")
async def criar_usuario_brasil(usuario: UsuarioBrasil):
    # CPF já validado automaticamente!
    return {
        "mensagem": "Usuário criado",
        "cpf": str(usuario.cpf),
        "cnpj": str(usuario.cnpj) if usuario.cnpj else None
    }

@app.post("/usuarios/mexico")
async def criar_usuario_mexico(usuario: UsuarioMexico):
    from doclatam.mx import CURP as CURPValidator
    
    # Extrair metadados
    metadata = CURPValidator.get_metadata(str(usuario.curp))
    
    return {
        "mensagem": "Usuario creado",
        "curp": str(usuario.curp),
        "fecha_nacimiento": metadata['birth_date'],
        "genero": metadata['gender'],
        "estado": metadata['state']
    }

# Teste:
# POST /usuarios/brasil
# {
#     "nome": "João Silva",
#     "cpf": "123.456.789-09"
# }
```

### Django Models

```python
from django.db import models
from doclatam.integrations.django import CPFField, CNPJField

class Cliente(models.Model):
    nome = models.CharField(max_length=100)
    email = models.EmailField(unique=True)
    cpf = CPFField(unique=True)  # Validação automática!
    telefone = models.CharField(max_length=20)
    criado_em = models.DateTimeField(auto_now_add=True)
    
    class Meta:
        verbose_name = "Cliente"
        verbose_name_plural = "Clientes"
        ordering = ['-criado_em']
    
    def __str__(self):
        return f"{self.nome} - {self.cpf}"

class Empresa(models.Model):
    razao_social = models.CharField(max_length=200)
    cnpj = CNPJField(unique=True)
    email = models.EmailField()
    
    def __str__(self):
        return f"{self.razao_social} - {self.cnpj}"

# Uso no Django Admin
from django.contrib import admin

@admin.register(Cliente)
class ClienteAdmin(admin.ModelAdmin):
    list_display = ['nome', 'cpf', 'email', 'criado_em']
    search_fields = ['nome', 'cpf', 'email']
    list_filter = ['criado_em']

# Formulários
from django import forms

class ClienteForm(forms.ModelForm):
    class Meta:
        model = Cliente
        fields = ['nome', 'cpf', 'email', 'telefone']
    
    def clean_cpf(self):
        from doclatam.br import CPF
        cpf = self.cleaned_data['cpf']
        return CPF.format(cpf)  # Formata automaticamente
```

### Pandas + Data Science

```python
import pandas as pd
from doclatam.br import CPF
from doclatam.bulk import validate_cpf_bulk

# Carregar dados
df = pd.read_csv('clientes.csv')
# Colunas: nome, cpf, email, cidade

# ===== VALIDAÇÃO EM MASSA =====
df['cpf_valido'] = validate_cpf_bulk(df['cpf'])

# ===== FORMATAÇÃO =====
df.loc[df['cpf_valido'], 'cpf'] = df.loc[df['cpf_valido'], 'cpf'].apply(CPF.format)

# ===== EXTRAÇÃO DE METADADOS =====
def extrair_regiao(cpf):
    if CPF.validate(cpf):
        return CPF.get_metadata(cpf).get('fiscal_region')
    return None

df['regiao_fiscal'] = df['cpf'].apply(extrair_regiao)

# ===== ANÁLISE =====
print("Distribuição por região fiscal:")
print(df['regiao_fiscal'].value_counts())

# ===== LIMPEZA =====
# Remover CPFs inválidos
df_limpo = df[df['cpf_valido']].copy()

# ===== EXPORTAÇÃO =====
df_limpo.to_csv('clientes_validados.csv', index=False)

print(f"Total de registros: {len(df)}")
print(f"CPFs válidos: {df['cpf_valido'].sum()}")
print(f"CPFs inválidos: {(~df['cpf_valido']).sum()}")
```

---

## 🚀 Casos de Uso Avançados

### 1. Sistema Multi-País com Factory Pattern

```python
from typing import Protocol
from doclatam.br import CPF
from doclatam.ar import DNI
from doclatam.mx import CURP

class DocumentValidator(Protocol):
    @staticmethod
    def validate(doc: str) -> bool: ...
    
    @staticmethod
    def format(doc: str) -> str: ...
    
    @staticmethod
    def generate() -> str: ...

class DocumentFactory:
    _validators = {
        'BR': {'cpf': CPF},
        'AR': {'dni': DNI},
        'MX': {'curp': CURP},
    }
    
    @classmethod
    def get_validator(cls, pais: str, tipo: str) -> DocumentValidator:
        pais_validators = cls._validators.get(pais.upper())
        if not pais_validators:
            raise ValueError(f"País {pais} não suportado")
        
        validator = pais_validators.get(tipo.lower())
        if not validator:
            raise ValueError(f"Tipo {tipo} não suportado para {pais}")
        
        return validator
    
    @classmethod
    def validar(cls, pais: str, tipo: str, documento: str) -> bool:
        validator = cls.get_validator(pais, tipo)
        return validator.validate(documento)
    
    @classmethod
    def formatar(cls, pais: str, tipo: str, documento: str) -> str:
        validator = cls.get_validator(pais, tipo)
        return validator.format(documento)

# Uso
factory = DocumentFactory()

# Validar
print(factory.validar('BR', 'cpf', '123.456.789-09'))  # True
print(factory.validar('AR', 'dni', '12345678'))        # True
print(factory.validar('MX', 'curp', 'ABCD901231HDFXYZ09'))  # True

# Formatar
print(factory.formatar('BR', 'cpf', '12345678909'))  # "123.456.789-09"
```

### 2. Processamento Assíncrono com AsyncIO

```python
import asyncio
from doclatam.br import CPF
from typing import List, Dict

async def validar_cpf_async(cpf: str) -> Dict[str, any]:
    """Simula validação assíncrona (útil para APIs externas)"""
    await asyncio.sleep(0.1)  # Simula I/O
    
    valido = CPF.validate(cpf)
    
    return {
        'cpf': cpf,
        'valido': valido,
        'formatado': CPF.format(cpf) if valido else None,
        'metadata': CPF.get_metadata(cpf) if valido else None
    }

async def processar_lote(cpfs: List[str]) -> List[Dict]:
    """Processa múltiplos CPFs em paralelo"""
    tasks = [validar_cpf_async(cpf) for cpf in cpfs]
    return await asyncio.gather(*tasks)

# Uso
async def main():
    cpfs = [
        "123.456.789-09",
        "000.000.000-00",
        "111.111.111-11",
        CPF.generate(),
        CPF.generate(),
    ]
    
    resultados = await processar_lote(cpfs)
    
    for resultado in resultados:
        print(f"CPF: {resultado['cpf']}")
        print(f"Válido: {resultado['valido']}")
        if resultado['valido']:
            print(f"Formatado: {resultado['formatado']}")
            print(f"Região: {resultado['metadata']['fiscal_region']}")
        print("-" * 50)

# Executar
asyncio.run(main())
```

### 3. Cache para Performance

```python
from functools import lru_cache
from doclatam.br import CPF
import time

# Sem cache
def validar_sem_cache(cpf: str) -> bool:
    return CPF.validate(cpf)

# Com cache
@lru_cache(maxsize=10000)
def validar_com_cache(cpf: str) -> bool:
    return CPF.validate(cpf)

# Benchmark
cpfs = [CPF.generate() for _ in range(1000)]

# Teste sem cache
start = time.time()
for _ in range(100):
    for cpf in cpfs:
        validar_sem_cache(cpf)
tempo_sem_cache = time.time() - start

# Teste com cache
start = time.time()
for _ in range(100):
    for cpf in cpfs:
        validar_com_cache(cpf)
tempo_com_cache = time.time() - start

print(f"Sem cache: {tempo_sem_cache:.2f}s")
print(f"Com cache: {tempo_com_cache:.2f}s")
print(f"Speedup: {tempo_sem_cache/tempo_com_cache:.2f}x")
```

### 4. Logging e Auditoria com Mascaramento

```python
import logging
from doclatam.br import CPF
from doclatam.privacy import mask_document

# Configurar logging
logging.basicConfig(
    level=logging.INFO,
    format='%(asctime)s - %(name)s - %(levelname)s - %(message)s'
)
logger = logging.getLogger(__name__)

class AuditoriaDocumentos:
    def __init__(self):
        self.validacoes = []
    
    def validar_e_auditar(self, cpf: str, usuario: str) -> bool:
        valido = CPF.validate(cpf)
        
        # Log com mascaramento
        cpf_mascarado = mask_document(cpf, level=2)
        logger.info(
            f"Usuário {usuario} validou CPF {cpf_mascarado}: "
            f"{'VÁLIDO' if valido else 'INVÁLIDO'}"
        )
        
        # Armazenar auditoria (com CPF completo)
        self.validacoes.append({
            'usuario': usuario,
            'cpf': cpf,
            'valido': valido,
            'timestamp': time.time()
        })
        
        return valido
    
    def relatorio(self):
        total = len(self.validacoes)
        validos = sum(1 for v in self.validacoes if v['valido'])
        
        print(f"Total de validações: {total}")
        print(f"Válidos: {validos} ({validos/total*100:.1f}%)")
        print(f"Inválidos: {total-validos} ({(total-validos)/total*100:.1f}%)")

# Uso
auditoria = AuditoriaDocumentos()

auditoria.validar_e_auditar("123.456.789-09", "admin")
auditoria.validar_e_auditar("000.000.000-00", "user1")
auditoria.validar_e_auditar(CPF.generate(), "user2")

auditoria.relatorio()
```

### 5. Extração de Documentos de Texto

```python
from doclatam.search import extract_documents
import re

# Texto com múltiplos documentos
texto_email = """
Prezado cliente,

Segue os dados para o cadastro:

Nome: João Silva
CPF: 123.456.789-09
CNPJ da empresa: 11.222.333/0001-81
Email: joao@exemplo.com

Atenciosamente,
Equipe de Cadastro
"""

# Extrair documentos
docs = extract_documents(texto_email, countries=['br'])
print("Documentos encontrados:")
print(docs)
# {
#     'cpf': ['123.456.789-09'],
#     'cnpj': ['11.222.333/0001-81']
# }

# Validar todos os documentos encontrados
from doclatam.br import CPF, CNPJ

for cpf in docs.get('cpf', []):
    print(f"CPF {cpf}: {'✅ Válido' if CPF.validate(cpf) else '❌ Inválido'}")

for cnpj in docs.get('cnpj', []):
    print(f"CNPJ {cnpj}: {'✅ Válido' if CNPJ.validate(cnpj) else '❌ Inválido'}")
```

---

## 🎓 Dicas e Boas Práticas

### ✅ Sempre valide antes de salvar no banco

```python
from doclatam.br import CPF

def cadastrar_usuario(nome: str, cpf: str):
    # ❌ ERRADO - não valida
    # salvar_no_banco(nome, cpf)
    
    # ✅ CORRETO - valida primeiro
    if not CPF.validate(cpf):
        raise ValueError("CPF inválido")
    
    cpf_formatado = CPF.format(cpf)
    salvar_no_banco(nome, cpf_formatado)
```

### ✅ Use integração Pydantic para validação automática

```python
# ❌ ERRADO - validação manual
class Usuario:
    def __init__(self, cpf: str):
        if not CPF.validate(cpf):
            raise ValueError("CPF inválido")
        self.cpf = cpf

# ✅ CORRETO - validação automática
from pydantic import BaseModel
from doclatam.integrations.pydantic import CPF

class Usuario(BaseModel):
    cpf: CPF  # Valida automaticamente!
```

### ✅ Mascara dados sensíveis em logs

```python
from doclatam.privacy import mask_document

# ❌ ERRADO - expõe CPF completo
logger.info(f"Processando CPF: {cpf}")

# ✅ CORRETO - mascara CPF
logger.info(f"Processando CPF: {mask_document(cpf, level=2)}")
```

---

Para mais exemplos, visite a [documentação oficial](https://github.com/sanchestech/doclatam).
