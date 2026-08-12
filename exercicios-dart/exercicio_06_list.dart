void main() {
  // 1. Criando as listas
  List<String> statusLista = ['NORMAL', 'ATENCAO', 'URGENTE'];
  List<double> densidades = [0.45, 0.65, 0.85, 0.95];

  // 2. Percorrendo a lista com for
  print('--- Status de Monitoramento ---');
  for (String status in statusLista) {
    print('Status suportado: $status');
  }

  // 3. Adicionando nova densidade
  densidades.add(0.75);
  print('\nTodas as densidades: $densidades');

  // 4. Filtrando densidades altas (>= 0.70)
  List<double> densidadesAltas = densidades.where((d) => d >= 0.70).toList();
  print('Densidades que exigem atenção (>= 0.70): $densidadesAltas');

  // 5. Quantidade total
  print('Total de medições de densidade registradas: ${densidades.length}');
}