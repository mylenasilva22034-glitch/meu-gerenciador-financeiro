# Meu Controle Financeiro

## Integrantes
- Integrante: **Dianna da Silva dos Santos**

> Projeto desenvolvido individualmente.

## Trilha
Desenvolvimento Mobile

## Descrição
Aplicação de linha de comando desenvolvida em Dart para registrar e acompanhar receitas e despesas. Os dados ficam armazenados em memória enquanto o programa está em execução.

## Funcionalidades
- Cadastro de receitas e despesas com identificador único.
- Listagem de todas as movimentações.
- Filtros por tipo ou categoria.
- Remoção por identificador.
- Resumo de receitas, despesas, saldo e despesas agrupadas por categoria.
- Validação de entradas e tratamento de erros.
- Simulação de carregamento assíncrono do resumo com `Future`, `async`, `await` e `Future.delayed`.

## Requisitos
- Dart SDK 3.0 ou superior.

## Como executar
1. Abra o terminal na pasta do projeto.
2. Execute `dart pub get`.
3. Execute `dart run`.

Para executar os testes automatizados:
```bash
dart test
```

## Exemplo de dados para demonstração
- Receita: Salário, R$ 2.500,00, categoria Trabalho.
- Despesa: Mercado, R$ 450,00, categoria Alimentação.
- Despesa: Transporte, R$ 120,00, categoria Transporte.

## Uso de inteligência artificial
A IA foi utilizada como apoio para estruturar o projeto, sugerir a organização das classes e revisar as validações e os cálculos. Os integrantes devem ler o código, adaptar nomes e apresentação, executar os testes e confirmar que compreendem cada funcionalidade antes da entrega.

## Observação
As movimentações são mantidas apenas na memória. Ao encerrar o programa, os dados cadastrados são perdidos, conforme o escopo do desafio.
