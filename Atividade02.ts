export interface Ialuno{
  aluno: string;
  curso: string;
  notas: number[];
}

class Aluno{
  aluno: string;
  curso: string;
  private notas: number[];

  constructor(aluno: string, curso: string, notas: number[]) {
    this.aluno = aluno;
    this.curso = curso;
    this.notas = notas;
  }
  // 1 PRIMEIRO METODO
  calcularMedia() {
    let guardaNotaTotal = 0

    for(const receptorDeNotas of this.notas) {
      if (this.notas.length === 0) {
        return 0
      }
      guardaNotaTotal += receptorDeNotas;
    }
    return guardaNotaTotal / this.notas.length
  }
  // 2 SEGUNDO METODO
  verificarSituacao() {
    if (this.calcularMedia() >= 7) {
      return "Aprovado"
    } else if (this.calcularMedia() >= 5) {
      return "Recuperação"
    } else {
      return "Reprovado"
    }
  }
  // 3 TERCEIRO METODO
  adicionarNotas(nota: number) {
    if (nota >= 0 || nota <= 10) {
      this.notas.push(nota)
      return true
    } else {
      return false
    }
  }
}

const aluno1 = new Aluno('guilherme', 'programacao', [])
const aluno2 = new Aluno('roberto', 'redes', [])


// adicionando notas
aluno1.adicionarNotas(5)
aluno1.adicionarNotas(10)
aluno1.adicionarNotas(3)
aluno1.adicionarNotas(6)
//
console.log("Media do aluno:",aluno1.calcularMedia())
console.log("Situação do aluno:",aluno1.verificarSituacao)

console.log(aluno1)

