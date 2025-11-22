# Changelog

Todas as mudanças notáveis neste projeto serão documentadas neste arquivo.

O formato é baseado em [Keep a Changelog](https://keepachangelog.com/pt-BR/1.0.0/),
e este projeto adere ao [Versionamento Semântico](https://semver.org/lang/pt-BR/).

## [1.0.1] - 2025-11-22

### Adicionado
- Extração de metadados de documentos (CURP, CPF, CUIT)
- Mascaramento de privacidade para logs
- Integração com Django (campos de modelo personalizados)
- Otimizações para ciência de dados (validação vetorizada)
- Ferramenta CLI para geração e validação
- Funcionalidade de busca e extração em textos não estruturados

### Melhorado
- Validações específicas por país aprimoradas
- Cobertura de testes expandida
- Documentação atualizada

## [1.0.0] - 2025-11-21

### Adicionado
- Validação para 11 países latino-americanos
- Brasil: CPF, CNPJ, PIS/PASEP, CNH, Título de Eleitor, Renavam, Placa Mercosul, Passaporte
- Argentina: DNI, CUIT/CUIL, Placa Mercosul, Passaporte
- Chile: RUT, Placa, Passaporte
- Uruguai: CI, Placa Mercosul, Passaporte
- Paraguai: RUC, CIC, Placa Mercosul, Passaporte
- Bolívia: CI, Placa, Passaporte
- Peru: DNI, RUC, Placa, Passaporte
- Equador: CI, RUC, Placa, Passaporte
- Colômbia: NIT, Placa, Passaporte
- Venezuela: RIF, CI, Placa, Passaporte
- México: CURP, RFC, Placa
- Método `generate()` para todos os validadores
- Integração nativa com Pydantic
- Utilitário `identify_plate()` para identificar país pela placa
- Sistema de exceções detalhadas
- Property-based testing com Hypothesis
- 57 testes unitários e de integração
- Documentação completa
- CI/CD com GitHub Actions

### Segurança
- Sanitização automática de entrada
- Validação robusta contra inputs maliciosos
- Testes com centenas de inputs aleatórios (Hypothesis)

[1.0.0]: https://github.com/sanchestech/doclatam/releases/tag/v1.0.0
