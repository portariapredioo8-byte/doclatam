# Contribuindo para DocLatam

Obrigado por considerar contribuir para a DocLatam! 🎉

## Como Contribuir

### Reportando Bugs

Abra uma issue incluindo:
- Descrição clara do problema
- Código para reproduzir
- Versão do Python e da biblioteca
- Comportamento esperado vs atual

### Sugerindo Funcionalidades

- Verifique se já não existe uma issue similar
- Descreva o caso de uso
- Explique por que seria útil para a comunidade

### Pull Requests

1. **Fork** o repositório
2. **Clone** seu fork: `git clone https://github.com/seu-usuario/doclatam.git`
3. **Crie uma branch**: `git checkout -b feature/minha-feature`
4. **Faça suas alterações**
5. **Rode os testes**: `python -m unittest discover tests`
6. **Commit**: `git commit -m "feat: adiciona validador XYZ"`
7. **Push**: `git push origin feature/minha-feature`
8. **Abra um Pull Request**

## Padrões de Código

### Estrutura de um Validador

```python
from ..core.base import BaseValidator

class NovoDoc(BaseValidator):
    @classmethod
    def validate(cls, doc: str) -> bool:
        doc = cls.clean(doc)
        # Lógica de validação
        return True
    
    @classmethod
    def format(cls, doc: str) -> str:
        doc = cls.clean(doc)
        # Lógica de formatação
        return doc
    
    @classmethod
    def generate(cls) -> str:
        # Lógica de geração
        return cls.format(generated)
```

### Testes Obrigatórios

Para cada novo validador, crie testes em `tests/`:

```python
def test_novo_doc_valid(self):
    self.assertTrue(NovoDoc.validate("documento-valido"))

def test_novo_doc_invalid(self):
    self.assertFalse(NovoDoc.validate("documento-invalido"))

def test_novo_doc_format(self):
    self.assertEqual(NovoDoc.format("123456"), "12.34.56")

def test_novo_doc_generate(self):
    doc = NovoDoc.generate()
    self.assertTrue(NovoDoc.validate(doc))
```

## Adicionando um Novo País

1. Crie diretório: `src/doclatam/xx/` (código ISO do país)
2. Crie `__init__.py` exportando validadores
3. Implemente validadores seguindo o padrão
4. Adicione testes em `tests/test_xx.py`
5. Atualize `README.md` com o novo país
6. Adicione exemplos de uso

## Commits Semânticos

Use o padrão [Conventional Commits](https://www.conventionalcommits.org/):

- `feat:` Nova funcionalidade
- `fix:` Correção de bug
- `docs:` Documentação
- `test:` Testes
- `refactor:` Refatoração
- `perf:` Performance
- `chore:` Manutenção

Exemplo: `feat(br): adiciona validador de passaporte`

## Código de Conduta

- Seja respeitoso e inclusivo
- Aceite críticas construtivas
- Foque no que é melhor para a comunidade
- Mostre empatia com outros membros

## Dúvidas?

Abra uma issue com a tag `question` ou entre em contato: contact@sanchestech.com

---

**Sanches Tech** - Obrigado por contribuir! 🚀
