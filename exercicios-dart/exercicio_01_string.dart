void main() {
  // 1. Criando as variáveis
  String codigoArea = 'BR116-KM045';
  String rodovia = 'BR-116';
  String localizacao = 'Registro / SP';
  String sensorId = 'SENS-TEMP-04';

  // 2. Ficha completa com interpolação
  print('=== Ficha da Área ===');
  print('Código: $codigoArea | Rodovia: $rodovia | Local: $localizacao | Sensor: $sensorId');
  
  // 3. Código da área em maiúsculas
  print('Código em maiúsculas: ${codigoArea.toUpperCase()}');
  
  // 4. Quantidade de caracteres do sensorId
  print('Tamanho do ID do sensor: ${sensorId.length}');
  
  // 5. Verificando se a rodovia contém hífen
  print('A rodovia contém hífen? ${rodovia.contains('-')}');
}