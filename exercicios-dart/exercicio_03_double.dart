void main() {
  // 1. Declarando as variáveis
  double densidade1 = 0.42;
  double densidade2 = 0.71;
  double densidade3 = 0.91;
  double temperatura = 29.5;
  double umidade = 58.2;

  // 2. Soma e Média
  double somaDensidades = densidade1 + densidade2 + densidade3;
  double mediaDensidades = somaDensidades / 3;

  print('Soma das densidades: ${somaDensidades.toStringAsFixed(2)}');
  print('Média das densidades: ${mediaDensidades.toStringAsFixed(2)}');
  
  print('Temperatura atual: ${temperatura.toStringAsFixed(1)} °C');
  print('Umidade atual: ${umidade.toStringAsFixed(1)} %');

  // 3. Verificação de maior densidade
  // Como sabemos os valores, verificamos o maior (densidade3)
  if (densidade1 >= 0.90 || densidade2 >= 0.90 || densidade3 >= 0.90) {
    print('AVISO DE URGÊNCIA: Densidade crítica atingida (>= 0.90).');
  }
}