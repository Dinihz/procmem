# PROC
Topicos:
- Entender que é um sistema de arquivos virtual (procfs)
- O Kernel gera esse diretório dinamicamente na RAM
- Não existe no disco — some ao desligar o computador
- Documentação: man proc

## O que é o /proc? (procfs)
- É um **sistema de arquivos virtual** (não ocupa espaço no SSD/HD).
- O Kernel do Linux expõe o estado do sistema e do hardware "fingindo" que são arquivos de texto comuns.
- Arquivos como `/proc/version` têm tamanho 0 bytes porque o texto é gerado pelo Kernel na memória RAM na hora em que o arquivo é lido.
- Segue a filosofia clássica do Unix: *"Tudo é um arquivo"*.

## /proc/meminfo — MemFree vs MemAvailable
- **MemTotal**: Total de RAM física do computador.
- **MemFree**: Memória puramente vazia/sem uso (cheia de zeros).
- **Cached / Buffers**: Memória usada pelo Kernel para acelerar leituras do disco guardando cópias de arquivos na RAM.
- **MemAvailable**: A memória **realmente utilizável** para abrir novos programas. É a soma de `MemFree` + a parte do `Cached` que o Linux pode jogar fora instantaneamente se um programa precisar.
- **Regra de ouro:** Para saber quanta RAM ainda posso gastar, olha-se sempre para `MemAvailable`, nunca apenas para `MemFree`.

## /proc/uptime
O arquivo contém dois números decimais (em segundos):
1. **Uptime do Sistema**: Tempo real decorrido desde que o computador foi ligado (ex: 2561 segundos ≈ 42 min).
2. **Idle Time Somado**: A soma do tempo que cada núcleo (core/thread) da CPU passou ocioso. Se a máquina tem 8 núcleos, esse número pode crescer até 8x mais rápido que o primeiro número!
- Para exibir o uptime humano no monitor, usamos o **primeiro valor**.

## /proc/cpuinfo — Núcleos Físicos vs. Lógicos
- **cpu cores**: Quantidade de núcleos físicos de silício no processador (ex: 4).
- **siblings**: Quantidade de fios de execução (threads/lógicos) suportados pelo hardware (ex: 8 com Hyper-Threading).
- **processor**: O Linux divide o `/proc/cpuinfo` em blocos, enumerando cada núcleo lógico de `0` até `N-1`.
- Para paralelismo e capacidade de execução simultânea do Sistema Operacional (e do Node.js via `os.cpus()`), o valor relevante é a quantidade de **núcleos lógicos** (8).

## /proc/[pid]/status — Ciclo de Vida e Estados de Processos
A maioria esmagadora dos processos passa 99% do tempo "dormindo" para poupar CPU e bateria enquanto aguarda eventos de I/O
(teclado, rede, timers).

Estados principais (`State`):
- **`R` (Running)**: Executando ativamente na CPU ou pronto na fila de agendamento.
- **`S` (Sleeping)**: Dormindo de forma interrompível (acorda quando o evento esperado acontece).
- **`D` (Disk sleep / Uninterruptible)**: Dormindo e esperando hardware de I/O (disco/NFS). Não pode ser acordado nem interrompido por sinais (nem `kill -9`).
- **`T` (Stopped)**: Pausado por sinal do usuário (ex: `Ctrl + Z` no terminal).
- **`Z` (Zombie)**: Processo já finalizado cujo pai ainda não coletou seu código de saída (`waitpid`). Não gasta RAM nem CPU, apenas ocupa uma entrada na tabela de PIDs.

 ## /proc/[pid]/comm vs. /proc/[pid]/cmdline
- **`comm`**:
    - Contém apenas o nome do executável.
    - Limite rígido do Kernel de 15 caracteres (`TASK_COMM_LEN - 1`). Nomes maiores são truncados.
    - Termina com quebra de linha `\n`.
- **`cmdline`**:
    - Contém a linha de comando completa com todos os argumentos passados ao programa.
    - Os argumentos são delimitados pelo caractere nulo (`\0`, byte zero do C), e não por espaços. Isso evita ambiguidade caso
  um argumento contenha espaços.
    - Para processar em JS: `cmdline.split('\0')`.
