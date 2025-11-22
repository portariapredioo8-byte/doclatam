# DocLatam

**DocLatam** is a robust Python library for validating and formatting Latin American documents, designed to help companies operating in Mercosur.

## Features

- **Brazil 🇧🇷**: CPF, CNPJ, PIS/PASEP, CNH, Renavam, Voter ID (Título de Eleitor), Mercosur License Plates.
- **Argentina 🇦🇷**: DNI, CUIL/CUIT, Mercosur License Plates.
- **Chile 🇨🇱**: RUT, Mercosur License Plates (future support).
- **Uruguay 🇺🇾**: Mercosur License Plates.

## Installation

```bash
pip install doclatam
```

## Usage

```python
from doclatam.br import CPF

if CPF.validate("123.456.789-00"):
    print("Valid CPF")
```
