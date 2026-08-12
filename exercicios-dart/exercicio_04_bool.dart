void main() {
  // 1. Criando as variáveis
  bool areaAtiva = true;
  bool sensorOnline = false; // Começamos como false para testar o aviso de IoT
  bool coletaHabilitada = true;
  bool intervencaoNecessaria = true;

  // 2. Imprimindo cada variável
  print('--- Status do Sistema ---');
  print('Área Ativa: $areaAtiva');
  print('Sensor Online: $sensorOnline');
  print('Coleta Habilitada: $coletaHabilitada');
  print('Intervenção Necessária: $intervencaoNecessaria');
  print('-------------------------');

  // 3. Validação de coleta (operador AND: &&)
  if (areaAtiva && sensorOnline && coletaHabilitada) {
    print('Sistema liberado para simular coleta de sensores.');
  } else {
    print('Não é possível simular coleta. Verifique os pré-requisitos.');
  }

  // 4. Aviso de IoT offline (operador de negação: !)
  if (!sensorOnline) {
    print('AVISO: Sensor offline - verificar a rede IoT.');
  }

  // 5. Acionamento de equipe
  if (intervencaoNecessaria) {
    print('AÇÃO: Equipe deve ser acionada imediatamente.');
  }
}