#!/bin/bash
# service_tool.sh - Herramienta para administrar servicios en Linux

if [ $# -lt 2 ]; then
    echo "Uso: $0 <servicio> <accion>"
    echo "Acciones: status | start | stop | restart | logs"
    exit 1
fi

SERVICIO=$1
ACCION=$2

case $ACCION in
    status)
        systemctl status $SERVICIO
        ;;
    start)
        sudo systemctl start $SERVICIO
        echo "$SERVICIO iniciado."
        ;;
    stop)
        sudo systemctl stop $SERVICIO
        echo "$SERVICIO detenido."
        ;;
    restart)
        sudo systemctl restart $SERVICIO
        echo "$SERVICIO reiniciado."
        ;;
    logs)
        journalctl -u $SERVICIO -n 20 --no-pager
        ;;
    *)
        echo "Acción no válida. Usa: status | start | stop | restart | logs"
        exit 1
        ;;
esac

