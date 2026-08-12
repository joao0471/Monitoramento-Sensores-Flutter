// 1. Declarando o Enum fora do main
enum StatusVegetacao { normal, atencao, urgente }

void main() {
  // 2. Data da coleta e Data baseada em DateTime
  DateTime dataColeta = DateTime(2026, 8, 12, 10, 30);
  
  // 3. Record nomeado
  ({String codigo, String rodovia, double densidade}) resumoArea = (
    codigo: 'SP330-KM210',
    rodovia: 'SP-330',
    densidade: 0.85
  );

  // 4. Status inicial
  StatusVegetacao statusArea = StatusVegetacao.atencao;

  // 5. Impressão inicial
  print('--- Relatório de Coleta ---');
  print('Data da Coleta: ${dataColeta.day}/${dataColeta.month}/${dataColeta.year}');
  print('Status Atual: ${statusArea.name}');
  print('Área: ${resumoArea.codigo} (${resumoArea.rodovia}) - Densidade: ${resumoArea.densidade}');

  // 6. Mudança de status e nova impressão
  statusArea = StatusVegetacao.urgente;
  print('\nATUALIZAÇÃO: O status mudou para ${statusArea.name}!');

  // 7. Próxima inspeção (somando 7 dias)
  DateTime proximaInspecao = dataColeta.add(const Duration(days: 7));
  print('Agendar próxima inspeção para: ${proximaInspecao.day}/${proximaInspecao.month}/${proximaInspecao.year}');
}