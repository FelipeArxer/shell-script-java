#!/usr/bin/env bash
################################################################################
#
# Nome:        run_java_batch.sh
# Versao:      1.0.0
# Descricao:   Script para rodar um processo java batch com argumentos.
#
# Uso:         run_java_batch.sh <arg1> <arg2> <arg3>
#
# Argumentos:
#   arg1       Argumento 1
#   arg2       Argumento 2
#   arg3       Argumento 3
#
# Autor:       Felipe Arxer <felipe.arxer@outlook.com>
# Criado:      02-08-2025
# Licenca:     Licenca MIT (mit-license.org)
#
################################################################################


# --- CONFIGURACAO DO SCRIPT ---
# Caminho do arquivo binario jar
JAR_PATH="/bin/processo-java-batch.jar"
# Caminho do arquivo de configuracao properties
CONFIG_PATH="/bin/config/processo-java-batch.properties"

# Configuracao da JVM
JAVA_PATH="java"
JAVA_OPTS="-Xms256m -Xmx2g"

# Caminho do arquivo de log
DIR="$(cd "$(dirname "$0")" && pwd)"
LOGFILE="${DIR}/$(basename "$0" .sh)_$(date +%Y%m%d).log"

echo "Logs serao salvo em: $LOGFILE"


# --- VALIDACAO DOS ARGUMENTOS ---
if [ "$#" -ne 3 ]; then
  echo "Argumentos esperados: $(basename "$0") <arg1> <arg2> <arg3>"
  echo "Quantidade de argumentos informada: $#"
  exit 1
fi

ARG1="$1"
ARG2="$2"
ARG3="$3"

echo "[$(date +'%F %T')] Iniciando processo java batch com os argumentos: $ARG1 $ARG2 $ARG3" | tee -a "$LOGFILE"

# --- EXECUCAO DO PROCESSO JAVA BATCH ---
if [ -n "$JAR_PATH" ] && [ -n "$CONFIG_PATH" ]; then
  $JAVA_PATH $JAVA_OPTS -jar "$JAR_PATH" "$CONFIG_PATH" "$ARG1" "$ARG2" "$ARG3" \
    2>&1 | tee -a "$LOGFILE"
else
  echo "ERRO: Variaveis JAR_PATH e/ou CONFIG_PATH nao configuradas no script." | tee -a "$LOGFILE"
  exit 2
fi

# --- VALIDACAO DA EXECUCAO ---
EXIT_CODE="${PIPESTATUS[0]}"

if [ "$EXIT_CODE" -ne 0 ]; then
  echo "[$(date +'%F %T')] ERRO: Execucao do processo java batch falhou, codigo de erro: $EXIT_CODE" | tee -a "$LOGFILE"
  exit "$EXIT_CODE"
fi

echo "[$(date +'%F %T')] Processo java batch concluido com sucesso." | tee -a "$LOGFILE"
exit 0
