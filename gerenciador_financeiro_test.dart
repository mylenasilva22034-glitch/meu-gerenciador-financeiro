import 'package:meu_gerenciador_financeiro/models/movimentacao.dart';
import 'package:meu_gerenciador_financeiro/services/gerenciador_financeiro.dart';
import 'package:test/test.dart';

void main() {
  group('GerenciadorFinanceiro', () {
    late GerenciadorFinanceiro gerenciador;

    setUp(() {
      gerenciador = GerenciadorFinanceiro();
    });

    test('cadastra receitas e despesas e calcula o saldo', () {
      gerenciador.adicionar(
        descricao: 'Salário',
        valor: 2000,
        tipo: TipoMovimentacao.receita,
        categoria: 'Trabalho',
      );
      gerenciador.adicionar(
        descricao: 'Mercado',
        valor: 350,
        tipo: TipoMovimentacao.despesa,
        categoria: 'Alimentação',
      );

      expect(gerenciador.totalReceitas, 2000);
      expect(gerenciador.totalDespesas, 350);
      expect(gerenciador.saldo, 1650);
    });

    test('agrupa despesas por categoria', () {
      gerenciador.adicionar(
        descricao: 'Almoço',
        valor: 30,
        tipo: TipoMovimentacao.despesa,
        categoria: 'Alimentação',
      );
      gerenciador.adicionar(
        descricao: 'Jantar',
        valor: 40,
        tipo: TipoMovimentacao.despesa,
        categoria: 'Alimentação',
      );

      expect(gerenciador.gastosPorCategoria['Alimentação'], 70);
    });

    test('remove movimentação e atualiza o saldo', () {
      final item = gerenciador.adicionar(
        descricao: 'Conta de luz',
        valor: 120,
        tipo: TipoMovimentacao.despesa,
        categoria: 'Casa',
      );

      expect(gerenciador.remover(item.id), isTrue);
      expect(gerenciador.totalDespesas, 0);
      expect(gerenciador.remover(999), isFalse);
    });

    test('não aceita valor inválido ou descrição vazia', () {
      expect(
        () => gerenciador.adicionar(
          descricao: 'Teste',
          valor: double.infinity,
          tipo: TipoMovimentacao.despesa,
          categoria: 'Teste',
        ),
        throwsArgumentError,
      );
      expect(
        () => gerenciador.adicionar(
          descricao: ' ',
          valor: 10,
          tipo: TipoMovimentacao.receita,
          categoria: 'Teste',
        ),
        throwsArgumentError,
      );
    });
  });
}
