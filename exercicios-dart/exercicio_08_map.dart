void main() {
  // 1. Criando o Map
  Map<String, dynamic> medicao = {
    'id': 101,
    'areaCodigo': 'BR116-KM045',
    'alturaVegetacao': 1.85,
    'densidade': 0.71,
    'temperatura': 28.5,
    'umidade': 62.0,
    'sensorId': null
  };

  // 2. Acessando e imprimindo valores
  print('--- Leitura Inicial ---');
  print('Área: ${medicao['areaCodigo']}');
  print('Densidade: ${medicao['densidade']}');
  print('Temperatura: ${medicao['temperatura']} °C');

  // 3. Atualizando valores
  medicao['sensorId'] = 'SENS-TEMP-04';
  medicao['densidade'] = 0.75;

  // 4. Percorrendo o Map atualizado
  print('\n--- Ficha Completa Atualizada ---');
  medicao.forEach((chave, valor) {
    print('$chave: $valor');
  });
}