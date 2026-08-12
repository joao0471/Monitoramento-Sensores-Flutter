void main() {
  // 1. Variável num genérica
  num leitura = 10;
  print('Leitura inicial (inteira): $leitura');
  
  leitura = 10.5;
  print('Leitura atualizada (decimal): $leitura');

  // 2. Variáveis opcionais (Null Safety: uso do ?)
  String? observacoes = null;
  double? inclinacaoTerreno = 15.3;

  // 3. Fallback com ?? (se for null, usa o texto à direita)
  print('Observações da área: ${observacoes ?? 'não informado'}');

  // 4. Checagem de segurança antes de usar métodos específicos
  if (inclinacaoTerreno != null) {
    print('Inclinação do Terreno: ${inclinacaoTerreno.toStringAsFixed(1)}°');
  }
}