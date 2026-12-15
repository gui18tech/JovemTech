// Armazene nome e duas notas de pelo menos três estudantes.x

// Utilize um array de objetos para organizar os registros.x

// Crie uma função que calcule a média.

// Utilize if/else para informar "Aprovado" quando a média for maior ou igual a 7 e "Reprovado" nos demais casos.

// Percorra os alunos utilizando for ou forEach.

// Trate valores de notas inválidos.

// Publique o código em um repositório GitHub com README e pelo menos dois commits.

// Sim eu codei olhando para isso :D


// Array de objetos
let notas = [
    {Aluno: 'Guilherme', primeiraNota: 5, segundaNota: 7},
    {Aluno: 'Davy', primeiraNota: 10, segundaNota: 3}
]
// Função que calcula media
function mediaDosAlunos(primeiraNota, segundaNota){
    const mediaDoAluno = (primeiraNota+segundaNota) / 2;
    if (mediaDoAluno >= 7) {
        return 'Aluno aprovado';
    } else{
        return 'Aluno reprovado';
    };
};
// Media do Guilherme
mediaDosAlunos(notas[0].primeiraNota, notas[0].segundaNota)

//Media do Davy
mediaDosAlunos(notas[1].primeiraNota, notas[1].segundaNota)

// Percorrendo as notas com foreach

notas.forEach((notas) => {
  if (((notas.primeiraNota+notas.segundaNota)/2) >= 7) {
    console.log('Passou!!!')
  } else {
    console.log("Reprovou")
  }
})