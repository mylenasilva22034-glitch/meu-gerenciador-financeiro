import 'dart:io';

import 'package:meu_gerenciador_financeiro/models/movimentacao.dart';
import 'package:meu_gerenciador_financeiro/services/gerenciador_financeiro.dart';

Future<void> main() async {
  final gerenciador = GerenciadorFinanceiro();

  print('\n==========================================');
  print('       MEU CONTROLE FINANCEIRO');
  print('  Organize seu dinheiro com facilidade!');
  print('==========================================');

  var executando = true;
  while (executando) {
    exibirMenu();
    final opcao = stdin.readLineSync()?.trim();

    try {
      switch (opcao) {
        case '1':
          cadastrarMovimentacao(gerenciador);
          break;
        case '2':
          listarMovimentacoes(gerenciador.movimentacoes);
          break;
        case '3':
          filtrarMovimentacoes(gerenciador);
          break;
        case '4':
          removerMovimentacao(gerenciador);
          break;
        case '5':
          await exibirResumo(gerenciador);
          break;
        case '0':
          executando = false;
          print('\nObrigado por utilizar o Meu Controle Financeiro!');
          break;
        default:
          print('\nOpção inválida. Digite uma opção do menu.');
      }
    } catch (erro) {
      print('\nNão foi possível concluir a operação: $erro');
    }

    if (executando) {
      print('\nPressione ENTER para continuar...');
      stdin.readLineSync();
    }
  }
}

void exibirMenu() {
  print('\n--------------- MENU ---------------');
  print('1 - Cadastrar movimentação');
  print('2 - Consultar todas as movimentações');
  print('3 - Filtrar movimentações');
  print('4 - Remover movimentação');
  print('5 - Resumo financeiro');
  print('0 - Sair');
  stdout.write('Escolha uma opção: ');
}

void cadastrarMovimentacao(GerenciadorFinanceiro gerenciador) {
  print('\n--- Novo cadastro ---');
  stdout.write('Tipo (1 - Receita / 2 - Despesa): ');
  final tipoEntrada = stdin.readLineSync()?.trim();
  final tipo = switch (tipoEntrada) {
    '1' => TipoMovimentacao.receita,
    '2' => TipoMovimentacao.despesa,
    _ => throw FormatException('Tipo inválido.'),
  };

  stdout.write('Descrição: ');
  final descricao = stdin.readLineSync() ?? '';

  stdout.write('Valor (ex.: 125,50 ou 125.50): ');
  final valorTexto = (stdin.readLineSync() ?? '').trim().replaceAll(',', '.');
  final valor = double.parse(valorTexto);

  stdout.write('Categoria: ');
  final categoria = stdin.readLineSync() ?? '';

  final nova = gerenciador.adicionar(
    descricao: descricao,
    valor: valor,
    tipo: tipo,
    categoria: categoria,
  );
  print('\nMovimentação cadastrada com sucesso!');
  print(nova);
}

void listarMovimentacoes(List<Movimentacao> movimentacoes) {
  print('\n--- Movimentações ---');
  if (movimentacoes.isEmpty) {
    print('Nenhuma movimentação cadastrada.');
    return;
  }
  for (final item in movimentacoes) {
    print(item);
  }
}

void filtrarMovimentacoes(GerenciadorFinanceiro gerenciador) {
  print('\n--- Filtrar movimentações ---');
  print('1 - Por tipo');
  print('2 - Por categoria');
  stdout.write('Escolha: ');
  final opcao = stdin.readLineSync()?.trim();

  if (opcao == '1') {
    stdout.write('Tipo (1 - Receita / 2 - Despesa): ');
    final tipo = switch (stdin.readLineSync()?.trim()) {
      '1' => TipoMovimentacao.receita,
      '2' => TipoMovimentacao.despesa,
      _ => throw FormatException('Tipo inválido.'),
    };
    listarMovimentacoes(gerenciador.filtrarPorTipo(tipo));
  } else if (opcao == '2') {
    stdout.write('Categoria: ');
    final categoria = stdin.readLineSync() ?? '';
    if (categoria.trim().isEmpty) {
      throw FormatException('A categoria não pode ficar vazia.');
    }
    listarMovimentacoes(gerenciador.filtrarPorCategoria(categoria));
  } else {
    print('Opção de filtro inválida.');
  }
}

void removerMovimentacao(GerenciadorFinanceiro gerenciador) {
  stdout.write('\nInforme o identificador que deseja remover: ');
  final id = int.parse(stdin.readLineSync()!.trim());
  if (gerenciador.remover(id)) {
    print('Movimentação #$id removida com sucesso.');
  } else {
    print('Não existe movimentação com o identificador #$id.');
  }
}

Future<void> exibirResumo(GerenciadorFinanceiro gerenciador) async {
  print('\nCarregando resumo financeiro...');
  await gerenciador.exibirResumoAssincrono();

  print('\n========== RESUMO FINANCEIRO ==========');
  print('Total de receitas: ${formatarReais(gerenciador.totalReceitas)}');
  print('Total de despesas: ${formatarReais(gerenciador.totalDespesas)}');
  print('Saldo disponível:  ${formatarReais(gerenciador.saldo)}');
  print('\nGastos por categoria:');

  final gastos = gerenciador.gastosPorCategoria;
  if (gastos.isEmpty) {
    print('Nenhuma despesa registrada.');
  } else {
    for (final entrada in gastos.entries) {
      print('- ${entrada.key}: ${formatarReais(entrada.value)}');
    }
  }
  print('=======================================');
}
