# en ModelSim: File > Change Directory a esta carpeta y escribir en la consola:  do simular.do

vlib work
vcom -93 semisumador.vhd sumador_completo.vhd
vcom -93 sumador_7bit.vhd sumador_8bit.vhd sumador_9bit.vhd sumador_10bit.vhd sumador_11bit.vhd
vcom -93 sumador_12bit.vhd sumador_13bit.vhd sumador_14bit.vhd sumador_15bit.vhd sumador_16bit.vhd
vcom -93 restador_7bit.vhd restador_16bit.vhd multiplicador_7x7.vhd multiplicador_8x8.vhd
vcom -93 comparador_1bit.vhd comparador_7bit.vhd demux1x6.vhd
vcom -93 mux_resultados.vhd selector_salida.vhd binario_a_bcd.vhd bcd_a_7seg.vhd decodificador_displays.vhd
vcom -93 principal.vhd tb_principal.vhd

vsim work.tb_principal

add wave -divider "entradas"
add wave -label KEY -radix binary /tb_principal/KEY
add wave -label "SW(9..7) registro" -radix unsigned {/tb_principal/SW(9 downto 7)}
add wave -label "SW(6..0) dato" -radix unsigned {/tb_principal/SW(6 downto 0)}

add wave -divider "registros guardados"
add wave -label A -radix unsigned /tb_principal/UUT/reg_A
add wave -label B -radix unsigned /tb_principal/UUT/reg_B
add wave -label C -radix unsigned /tb_principal/UUT/reg_C
add wave -label D -radix unsigned /tb_principal/UUT/reg_D
add wave -label E -radix unsigned /tb_principal/UUT/reg_E
add wave -label F -radix unsigned /tb_principal/UUT/reg_F

add wave -divider "comparador E vs F"
add wave -label "E = F" /tb_principal/UUT/es_igual
add wave -label "E < F" /tb_principal/UUT/es_menor
add wave -label "E > F" /tb_principal/UUT/es_mayor

add wave -divider "resultado"
add wave -label "|X|" -radix unsigned /tb_principal/UUT/resultado_X
add wave -label "signo X" /tb_principal/UUT/bit_signo

add wave -divider "lo que se manda a los displays"
add wave -label "valor" -radix unsigned /tb_principal/UUT/valor_display
add wave -label "signo" /tb_principal/UUT/signo_display
add wave -label "decenas de mil" -radix unsigned /tb_principal/UUT/decenas_mil
add wave -label "unidades de mil" -radix unsigned /tb_principal/UUT/unidades_mil
add wave -label "centenas" -radix unsigned /tb_principal/UUT/centenas
add wave -label "decenas" -radix unsigned /tb_principal/UUT/decenas
add wave -label "unidades" -radix unsigned /tb_principal/UUT/unidades

add wave -divider "salidas de la tarjeta"
add wave -label "protoboard signo" -radix binary /tb_principal/seg_signo
add wave -label "protoboard dm" -radix binary /tb_principal/seg_dm
add wave -label HEX3 -radix binary /tb_principal/HEX3
add wave -label HEX2 -radix binary /tb_principal/HEX2
add wave -label HEX1 -radix binary /tb_principal/HEX1
add wave -label HEX0 -radix binary /tb_principal/HEX0
add wave -label LEDR -radix binary /tb_principal/LEDR
add wave -label LEDG -radix unsigned /tb_principal/LEDG

# quita los avisos del tiempo 0
set NumericStdNoWarnings 1

run -all
wave zoom full
