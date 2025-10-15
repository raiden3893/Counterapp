/// Caso de uso: decrementar sin permitir valores negativos.
class DecrementCounter {
  const DecrementCounter();
  int call(int current) => current > 0 ? current - 1 : current;
}
