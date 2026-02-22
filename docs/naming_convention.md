Elemento Architetturale     Standard Applicato    Esempio Pratico
---
Modulo/File                 snake_case            array_multiplier.sv
Costante/Parametro          UPPER_SNAKE_CASE      WORD_LENGTH
Input Port                  Suffisso _i           xi_i
Output Port                 Suffisso _o           si_o
Segnale Combinatorio        Suffisso _d           sum_d
Registro (Flip-Flop)        Suffisso _q           pipeline_q
Definizione Tipo            Suffisso _t           mac_data_t

Albero delle Directory Standard:
* rtl/ (Register Transfer Level)
Contenuto: Codice sorgente SystemVerilog strettamente sintetizzabile.
File tipici: complex_mac.sv, mac_params_pkg.sv.
* tb/ (Testbench)
Contenuto: Codice di verifica non sintetizzabile, modelli comportamentali, file di stimolo.
File tipici: complex_mac_tb.sv, test_vectors.hex.
* sim/ (Simulation)
Contenuto: File eseguibili del simulatore e dump temporali dei segnali (forme d'onda). Questa cartella deve essere esclusa dal controllo di versione (.gitignore).
File tipici: waves.vcd, sim.vvp, log di simulazione.
* syn/ (Synthesis)
Contenuto: Vincoli di sintesi (constraints), report di timing/area e netlist post-sintesi. Da escludere dal controllo di versione.
File tipici: constraints.sdc (o .xdc), timing_report.txt.
* scripts/ (Automation)
Contenuto: Script per automatizzare i flussi di linting, compilazione e simulazione senza interazione manuale con l'interfaccia grafica.
File tipici: Makefile, run_sim.py, build.tcl.
* docs/ (Documentation)
Contenuto: Specifiche di progetto e documentazione dell'architettura.
File tipici: MultiplyAndAccumulate.pdf, diagrammi a blocchi.
