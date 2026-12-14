enum TipoMovimentacao { receita, despesa }

class Movimentacao {
  final int id;
  final String descricao;
  final double valor;
  final TipoMovimentacao tipo;
  final String categoria;

  const Movimentacao({
    required this.id,
    required this.descricao,
    required this.valor,
    required this.tipo,
    required this.categoria,
  });

  @override
  String toString() {
    final tipoTexto = tipo == TipoMovimentacao.receita ? 'Receita' : 'Despesa';
    return '#$id | $tipoTexto | $descricao | ${formatarReais(valor)} | $categoria';
  }
}

String formatarReais(double valor) {
  final negativo = valor < 0;
  final absoluto = valor.abs().toStringAsFixed(2).split('.');
  final inteiro = absoluto[0];
  final buffer = StringBuffer();
  for (var i = 0; i < inteiro.length; i++) {
    if (i > 0 && (inteiro.length - i) % 3 == 0) buffer.write('.');
    buffer.write(inteiro[i]);
  }
  return '${negativo ? '-' : ''}R\$ ${buffer.toString()},${absoluto[1]}';
}
