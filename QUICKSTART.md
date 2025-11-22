# 🚀 Início Rápido - DocLatam

Guia de 5 minutos para começar a usar a DocLatam.

## 📦 Instalação

```bash
pip install doclatam
```

## ⚡ Primeiro Uso

### 1. Validação Simples

```python
from doclatam.br import CPF

# Validar um CPF
if CPF.validate("123.456.789-09"):
    print("✅ CPF válido!")
else:
    print("❌ CPF inválido!")
```

### 2. Formatação

```python
from doclatam.br import CPF

# Formatar CPF (remove caracteres especiais e formata)
cpf_formatado = CPF.format("12345678909")
print(cpf_formatado)  # "123.456.789-09"
```

### 3. Geração (para testes)

```python
from doclatam.br import CPF

# Gerar CPF válido aleatório
cpf_teste = CPF.generate()
print(cpf_teste)  # "275.531.252-10"
```

## 🌎 Outros Países

### Brasil 🇧🇷

```python
from doclatam.br import CPF, CNPJ, PIS

CPF.validate("123.456.789-09")
CNPJ.validate("11.222.333/0001-81")
PIS.validate("120.4567.890-1")
```

### Argentina 🇦🇷

```python
from doclatam.ar import DNI, CUIT

DNI.validate("12.345.678")
CUIT.validate("20-12345678-6")
```

### México 🇲🇽

```python
from doclatam.mx import CURP, RFC

CURP.validate("ABCD901231HDFXYZ09")
RFC.validate("ABC123456XYZ")
```

### Chile 🇨🇱

```python
from doclatam.cl import RUT

RUT.validate("12.345.678-K")
```

## 🔥 Funcionalidades Avançadas

### Extração de Metadados

```python
from doclatam.br import CPF
from doclatam.mx import CURP

# CPF - região fiscal
metadata = CPF.get_metadata("123.456.789-09")
print(metadata['fiscal_region'])  # "São Paulo"

# CURP - nascimento, gênero, estado
metadata = CURP.get_metadata("ABCD901231HDFXYZ09")
print(metadata['birth_date'])  # "1990-12-31"
print(metadata['gender'])       # "H"
print(metadata['state'])        # "Hidalgo"
```

### Integração com Pydantic

```python
from pydantic import BaseModel
from doclatam.integrations.pydantic import CPF

class Usuario(BaseModel):
    nome: str
    cpf: CPF  # Validação automática!

# Uso
user = Usuario(nome="João", cpf="123.456.789-09")
```

### CLI Tool

```bash
# Gerar documentos
doclatam generate cpf

# Validar
doclatam validate cpf 123.456.789-09

# Formatar
doclatam format cpf 12345678909
```

## 📚 Próximos Passos

- **Exemplos Completos**: Veja [EXAMPLES.md](EXAMPLES.md) para exemplos detalhados
- **Documentação**: Leia o [README.md](README.md) completo
- **Contribuir**: Veja [CONTRIBUTING.md](CONTRIBUTING.md)

## 🆘 Ajuda

- **Issues**: https://github.com/sanchestech/doclatam/issues
- **Discussions**: https://github.com/sanchestech/doclatam/discussions
- **PyPI**: https://pypi.org/project/doclatam/

---

**Desenvolvido por Sanches Tech** 🚀
