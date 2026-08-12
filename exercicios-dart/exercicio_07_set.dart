void main() {
  // 1. Criando o Set
  Set<String> rodovias = {'SP-280', 'BR-116', 'SP-330'};
  
  // 2. Tentando adicionar duplicado e um novo
  rodovias.add('SP-280'); // O Set vai ignorar automaticamente
  rodovias.add('BR-101');

  // 3. Imprimindo o resultado
  print('Rodovias monitoradas (sem repetição): $rodovias');

  // 4. Verificação e tamanho
  print('A rodovia BR-116 está no monitoramento? ${rodovias.contains('BR-116')}');
  print('Quantidade total de rodovias únicas: ${rodovias.length}');
}