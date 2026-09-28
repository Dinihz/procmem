O que é um PID? Process ID (Identificador de PRocesso) Todo e qualquer processo no Linux recebe um numero inteiro unico do Kernel.


explicando de uma forma simples o que é:
Imagina que o sistema operacional do linux é um grande hotel e cada programa rodando é um hospede em um quarto.

Cada quarto tem um numero que é um registro chamado PID.

E o proc/self ele é como se fosse uma busca do hospece usando o PID dele. entao se eu quero ver o hsopede do quarto 1023 eu busco ele no sisteminha do hotel.

Ou seja o /proc/self signinfica 'eu mesmo', uma pasta que muda de conteudo de quem está olahdno pra ela. 

O que é uma memoria virutal vs. memoria real?
Quando o programa como o node está rodando, ele nao fala direto com o pente memoria RAM fisica, o kernel do linux entrega para o programa uma ilusao chamada memoria virtual.

Entao o programa ele pede para o linux:
Ei linux,k me reserva ai 1GB de memoria virutal para caso eu precise guardar mais coisas.

Mas ai o linux ele é esperto, ele nao coluca esse 1GB na memoria RAM fisica imediatamente... Ele so vai gastar os pentes de ram de verdade quando o programa realemente for la e gravar os dados naquela memoria.

ai que vem a pegadinha do malandro: 
 1. VmSize (Virtual Memory Size):
  É o tamanho total da ilusão virtual que o programa reservou. (Muito frequentemente é um valor gigante, bem
  maior do que a RAM real usada).
  2. VmPeak (Virtual Memory Peak):
  Foi o pico máximo de memória virtual que ele já reservou desde que iniciou.
  3. VmRSS — Resident Set Size:
  Resident significa "o que está residindo/morando de fato na RAM física agora".				
  Ou seja: dos 39.712 kB que ele reservou virtualmente, apenas 36.904 kB estão ocupando os seus pentes de RAM
  física neste exato instante.

  =======================================

Promises JS
Uma promise é simplesmente um objeto JavaScript que representa um valor que voce ainda nao tem agora, mas tera no futuro (ou um erro.)

tem 3 estados:
- pending: pendente está trabalhando.
- fulfilled: resolvida deu ccerto e recebeu o dado.
- rejected: deu erro e foi rejeitado

async/await
Permiti que voce escreva um coidgo assincrono com a mesma facilidade e aparencia de um codigo sincrono comum.

- async: colocamos antes da funcao e qualquer funcao com async automaticamente empacota o seu retorno dentro de uma promise resolvida.

- await: so pode ser udado dentro de funcoes aasyncq o que ele diz ao js: "pause a execucao desta funcao especifica e espera essa Promise terminar. Quando o dado chegar, desempacote o valor para mim e continue na linha seguinte."
