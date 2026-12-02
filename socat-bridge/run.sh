#!/usr/bin/with-contenv bashio

# Array con le configurazioni: "porta_locale:ip_dest:porta_dest:nome"
CONFIGURAZIONI=(
    "83:192.168.10.105:80:Refoss"
    "84:192.168.188.83:80:INIM"
    "502:192.168.110.60:502:INIMMODBUS2"
    "10005:10.100.100.100:10005:TECNOALARM"
	"6004:192.168.188.83:6004:INIMCENTRALE"
)

#    "502:192.168.1.120:502:INIMMODBUS"
#"83:192.168.1.120:80:INIM"

avvia_socat() {
    local config=$1
    IFS=':' read -r porta_locale ip_dest porta_dest nome <<< "$config"
    
    echo "Avvio $nome: porta $porta_locale -> $ip_dest:$porta_dest"
    socat TCP-LISTEN:$porta_locale,fork,reuseaddr TCP:$ip_dest:$porta_dest &
}

echo "Avvio dei bridge Socat..."

for config in "${CONFIGURAZIONI[@]}"; do
    avvia_socat "$config"
done

echo "Tutti i bridge sono attivi"
wait