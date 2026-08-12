void main() {
  // 1. Declarando as variáveis
  int idArea = 5;
  int idMedicao = 102;
  int totalMedicoes = 45;
  int sensoresAtivos = 8;
  int alertasAbertos = 4;

  // 2. Soma de idArea + idMedicao
  print('Soma de idArea e idMedicao: ${idArea + idMedicao}');
  
  // 3. Próximo ID de medição
  print('Próximo ID de medição: ${idMedicao + 1}');

  // 4. Lógica de alertas
  if (alertasAbertos >= 3) {
    print('Status: Operação crítica');
  } else {
    print('Status: Operação estável');
  }

  // 5. O dobro de sensores ativos
  print('O dobro de sensores ativos: ${sensoresAtivos * 2}');
}