#!/bin/bash

# ============================================================
# procmon — Script para criar Milestones e Issues no GitHub
# Uso: bash scripts/create-issues.sh
# Pré-requisito: gh auth login
# ============================================================

REPO="Dinihz/procmon"

echo "🚀 Criando Milestones..."

# --- Milestones ---

gh api repos/$REPO/milestones --method POST \
  --field title="Milestone 1 — CLI: Buscador de Processos" \
  --field description="Ler /proc, filtrar PIDs, buscar por nome, calcular memória RAM e exibir resultado no terminal." \
  --silent && echo "✔ Milestone 1 criado"

gh api repos/$REPO/milestones --method POST \
  --field title="Milestone 2 — Linux Internals" \
  --field description="Explorar /proc profundamente e entender o que cada arquivo representa no Linux." \
  --silent && echo "✔ Milestone 2 criado"

gh api repos/$REPO/milestones --method POST \
  --field title="Milestone 3 — Gerenciador de Processos" \
  --field description="Funcionalidades de ps/top/htop: listar, ordenar, filtrar e monitorar processos." \
  --silent && echo "✔ Milestone 3 criado"

echo ""
echo "🏷️  Criando Labels..."

gh label create "feature"  --repo $REPO --color "0075ca" --description "Nova funcionalidade" 2>/dev/null
gh label create "study"    --repo $REPO --color "e4e669" --description "Issue de estudo/exploração" 2>/dev/null
gh label create "refactor" --repo $REPO --color "d93f0b" --description "Refatoração de código existente" 2>/dev/null
gh label create "fase-1"   --repo $REPO --color "bfd4f2" --description "Milestone 1 — CLI" 2>/dev/null
gh label create "fase-2"   --repo $REPO --color "bfd4f2" --description "Milestone 2 — Linux Internals" 2>/dev/null
gh label create "fase-3"   --repo $REPO --color "bfd4f2" --description "Milestone 3 — Gerenciador" 2>/dev/null

echo "✔ Labels criadas"
echo ""
echo "📋 Criando Issues — Milestone 1..."

gh issue create --repo $REPO \
  --title "[FEAT] Ler todos os PIDs de /proc via fs.readdir" \
  --body "- Usar \`node:fs/promises\`
- Filtrar apenas entradas numéricas (os PIDs)
- Retornar array com todos os PIDs ativos" \
  --milestone "Milestone 1 — CLI: Buscador de Processos" \
  --label "feature,fase-1" && echo "✔ Issue criada"

gh issue create --repo $REPO \
  --title "[FEAT] Ler o nome de cada processo via /proc/[pid]/comm" \
  --body "- Para cada PID, ler o arquivo \`/proc/[pid]/comm\`
- Usar \`async/await\` com \`try/catch\` interno
- Ignorar silenciosamente processos que fecharam durante a leitura" \
  --milestone "Milestone 1 — CLI: Buscador de Processos" \
  --label "feature,fase-1" && echo "✔ Issue criada"

gh issue create --repo $REPO \
  --title "[FEAT] Filtrar processos pelo nome informado pelo usuário" \
  --body "- Receber argumento via \`process.argv[2]\`
- Comparar nome com \`.trim()\` para remover \`\\n\` do arquivo
- Retornar array com os PIDs que correspondem ao nome" \
  --milestone "Milestone 1 — CLI: Buscador de Processos" \
  --label "feature,fase-1" && echo "✔ Issue criada"

gh issue create --repo $REPO \
  --title "[FEAT] Ler memória RAM real (VmRSS) de /proc/[pid]/status" \
  --body "- Para cada PID encontrado, ler \`/proc/[pid]/status\`
- Extrair a linha que começa com \`VmRSS:\`
- Parsear o valor numérico em kB" \
  --milestone "Milestone 1 — CLI: Buscador de Processos" \
  --label "feature,fase-1" && echo "✔ Issue criada"

gh issue create --repo $REPO \
  --title "[FEAT] Somar memória total de todos os processos encontrados" \
  --body "- Somar todos os valores de VmRSS coletados
- Converter kB → MB → GB conforme o tamanho
- Guardar também a memória individual de cada PID" \
  --milestone "Milestone 1 — CLI: Buscador de Processos" \
  --label "feature,fase-1" && echo "✔ Issue criada"

gh issue create --repo $REPO \
  --title "[FEAT] Exibir resultado formatado no terminal" \
  --body "- Mostrar: nome do processo, quantidade de PIDs, memória total
\`\`\`
=== PROCMON ===
Process:  chrome
PIDs:     23
Memory:   1.2 GB
\`\`\`" \
  --milestone "Milestone 1 — CLI: Buscador de Processos" \
  --label "feature,fase-1" && echo "✔ Issue criada"

gh issue create --repo $REPO \
  --title "[FEAT] Validar quando o processo não existe" \
  --body "- Se nenhum PID for encontrado, exibir mensagem clara
- Exemplo: \`Process \"chrome\" not found.\`
- Encerrar o processo com \`process.exit(1)\`" \
  --milestone "Milestone 1 — CLI: Buscador de Processos" \
  --label "feature,fase-1" && echo "✔ Issue criada"

gh issue create --repo $REPO \
  --title "[REFACTOR] Organizar código em funções separadas" \
  --body "- Separar responsabilidades em funções específicas:
  - \`buscarPIDs(nome)\` — retorna array de PIDs
  - \`lerMemoria(pid)\` — retorna VmRSS de um processo
  - \`formatarSaida(resultado)\` — imprime no terminal" \
  --milestone "Milestone 1 — CLI: Buscador de Processos" \
  --label "refactor,fase-1" && echo "✔ Issue criada"

echo ""
echo "📋 Criando Issues — Milestone 2..."

gh issue create --repo $REPO \
  --title "[STUDY] O que é /proc e por que ele existe?" \
  --body "- Entender que é um sistema de arquivos virtual (procfs)
- O Kernel gera esse diretório dinamicamente na RAM
- Não existe no disco — some ao desligar o computador
- Documentação: \`man proc\`" \
  --milestone "Milestone 2 — Linux Internals" \
  --label "study,fase-2" && echo "✔ Issue criada"

gh issue create --repo $REPO \
  --title "[STUDY] Explorar /proc/meminfo" \
  --body "- Entender os campos: MemTotal, MemFree, MemAvailable, Buffers, Cached
- Qual a diferença entre MemFree e MemAvailable?
- Como calcular a memória realmente em uso?" \
  --milestone "Milestone 2 — Linux Internals" \
  --label "study,fase-2" && echo "✔ Issue criada"

gh issue create --repo $REPO \
  --title "[STUDY] Explorar /proc/uptime" \
  --body "- Entender os dois valores retornados
- O que é o segundo número (idle time)?
- Como converter segundos em horas/minutos?" \
  --milestone "Milestone 2 — Linux Internals" \
  --label "study,fase-2" && echo "✔ Issue criada"

gh issue create --repo $REPO \
  --title "[STUDY] Explorar /proc/[pid]/status" \
  --body "- Entender todos os campos de memória: VmSize, VmPeak, VmRSS, VmSwap
- Qual a diferença entre VmSize e VmRSS?
- O que é o campo State? (R, S, D, Z...)" \
  --milestone "Milestone 2 — Linux Internals" \
  --label "study,fase-2" && echo "✔ Issue criada"

gh issue create --repo $REPO \
  --title "[STUDY] Diferença entre /proc/[pid]/cmdline e /proc/[pid]/comm" \
  --body "- \`comm\`: apenas o nome do executável (max 15 chars)
- \`cmdline\`: linha de comando completa com argumentos
- Por que os argumentos em cmdline são separados por \`\\0\` e não por espaço?" \
  --milestone "Milestone 2 — Linux Internals" \
  --label "study,fase-2" && echo "✔ Issue criada"

echo ""
echo "📋 Criando Issues — Milestone 3..."

gh issue create --repo $REPO \
  --title "[FEAT] Listar todos os processos do sistema" \
  --body "- Sem filtro de nome: listar todos os processos ativos
- Exibir: PID, nome, memória (VmRSS)
- Formato similar ao \`ps\`" \
  --milestone "Milestone 3 — Gerenciador de Processos" \
  --label "feature,fase-3" && echo "✔ Issue criada"

gh issue create --repo $REPO \
  --title "[FEAT] Flag --sort: ordenar processos por memória" \
  --body "- Suportar: \`procmon --sort mem\`
- Ordenar do maior para o menor consumo
- Futuramente suportar \`--sort cpu\`" \
  --milestone "Milestone 3 — Gerenciador de Processos" \
  --label "feature,fase-3" && echo "✔ Issue criada"

gh issue create --repo $REPO \
  --title "[FEAT] Flag --pid: inspecionar processo específico" \
  --body "- Suportar: \`procmon --pid 1201\`
- Mostrar detalhes completos de um único PID
- Exibir: nome, estado, memória virtual, memória real, swap" \
  --milestone "Milestone 3 — Gerenciador de Processos" \
  --label "feature,fase-3" && echo "✔ Issue criada"

gh issue create --repo $REPO \
  --title "[FEAT] Flag --watch: modo monitoramento contínuo" \
  --body "- Suportar: \`procmon --watch\` ou \`procmon chrome --watch\`
- Atualizar a cada 2 segundos
- Limpar o terminal a cada atualização (\`console.clear()\`)" \
  --milestone "Milestone 3 — Gerenciador de Processos" \
  --label "feature,fase-3" && echo "✔ Issue criada"

echo ""
echo "✅ Concluído! Acesse: https://github.com/$REPO/issues"
