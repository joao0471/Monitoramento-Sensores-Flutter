// 1. Enum
enum StatusVegetacao { normal, atencao, urgente }

// 2. Classe customizada (com construtor, variáveis e métodos)
class AreaMonitoramento {
  int id;
  String codigo;
  String rodovia;
  StatusVegetacao status;
  double? densidade;       // Null safety (?)
  String? observacao;      // Null safety (?)

  AreaMonitoramento({
    required this.id,
    required this.codigo,
    required this.rodovia,
    required this.status,
    this.densidade,
    this.observacao,
  });

  // Método para simular nova leitura e atualizar status
  void atualizarLeitura(double novaDensidade, String novaObs) {
    densidade = novaDensidade;
    observacao = novaObs;
    if (novaDensidade >= 0.90) {
      status = StatusVegetacao.urgente;
    } else if (novaDensidade >= 0.70) {
      status = StatusVegetacao.atencao;
    } else {
      status = StatusVegetacao.normal;
    }
  }
}

void main() {
  // 3. Tipos básicos (String, bool, num, DateTime)
  String nomeSistema = 'VerdeSmart Analytics';
  bool sistemaOperacional = true;
  num metaDensidadeSegura = 0.50;
  DateTime dataAtual = DateTime.now();

  if (!sistemaOperacional) return; // Trava de segurança

  // 4. Instanciando as áreas (completando >= 2 áreas)
  AreaMonitoramento area1 = AreaMonitoramento(
    id: 101,
    codigo: 'SP280-KM120',
    rodovia: 'SP-280',
    status: StatusVegetacao.normal,
    densidade: 0.45,
    // Sem observação propositalmente para testar o fallback de null
  );

  AreaMonitoramento area2 = AreaMonitoramento(
    id: 102,
    codigo: 'BR116-KM045',
    rodovia: 'BR-116',
    status: StatusVegetacao.atencao,
    densidade: 0.75,
    observacao: 'Vegetação alta nas margens',
  );

  // 5. List
  List<AreaMonitoramento> listaAreas = [area1, area2];

  // 6. Set (Garante que as rodovias não sejam duplicadas na contagem)
  Set<String> rodoviasUnicas = {area1.rodovia, area2.rodovia};

  // 7. Map (Resumo de dados brutos)
  Map<String, dynamic> configSensor = {
    'tempAtual': 29.5,
    'umidade': 55.2,
    'bateria': '98%',
  };

  // 8. Record (Resumo super rápido de área)
  ({String cod, double meta}) infoGeral = (cod: area1.codigo, meta: metaDensidadeSegura.toDouble());

  // === SIMULAÇÃO DE MUDANÇA DE STATUS ===
  print('>> Simulando nova medição recebida via IoT...');
  // A Área 1 vai receber uma densidade crítica
  area1.atualizarLeitura(0.95, 'Urgente: Árvore caída no acostamento');

  // === RELATÓRIO FINAL ===
  print('\n========== $nomeSistema ==========');
  print('Data do Relatório: ${dataAtual.day}/${dataAtual.month}/${dataAtual.year}');
  print('Total de Áreas Monitoradas: ${listaAreas.length}');
  
  // Cálculo de média
  double somaTotal = 0;
  for (var area in listaAreas) {
    somaTotal += (area.densidade ?? 0.0);
  }
  print('Média Geral de Densidade: ${(somaTotal / listaAreas.length).toStringAsFixed(2)}');
  print('Rodovias Analisadas: $rodoviasUnicas');
  print('Temperatura Média: ${configSensor['tempAtual']}°C');
  
  print('\n--- DETALHAMENTO DE STATUS ---');
  for (var area in listaAreas) {
    print('- ${area.codigo} (${area.rodovia}): [${area.status.name.toUpperCase()}]');
    // Usando ?? para tratar o null
    print('  Detalhe: ${area.observacao ?? "Nenhuma observação informada"}'); 
  }
  
  print('--------------------------------------');
  print('Meta de Segurança do Record: Area ${infoGeral.cod} deve manter <= ${infoGeral.meta}');
}