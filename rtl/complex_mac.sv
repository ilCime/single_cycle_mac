`timescale 1ns/1ns

module complex_mac_m #(parameter N = 8) (
   input  logic                clk,
   input  logic                reset,
   input  logic signed [N-1:0] xR, xI, 
   input  logic signed [N-1:0] yR, yI, 
   input  logic signed [N-1:0] sR, sI,
   output logic signed [N-1:0] outR, outI,
   output logic                ovf_sticky
);

   // --- Segnali Interni ---
   logic signed [2*N-1:0] pRR, pII, pRI, pIR; // Prodotti (doppia precisione)
   logic signed [N-1:0]   sub_res, add_res;   // Risultati intermedi troncati
   logic ovf1, ovf2, ovf3, ovf4;              // Overflow parziali
   logic math_ovf, current_ovf;               // Overflow combinati

   // --- 1. Moltiplicazioni ---
   // Quattro moltiplicatori in parallelo
   multiplier_m #(N) mult1 (.fact1(xR), .fact2(yR), .prod(pRR));
   multiplier_m #(N) mult2 (.fact1(xI), .fact2(yI), .prod(pII));
   multiplier_m #(N) mult3 (.fact1(xR), .fact2(yI), .prod(pRI));
   multiplier_m #(N) mult4 (.fact1(xI), .fact2(yR), .prod(pIR));

   // --- 2. Calcolo Parte Reale: (xR*yR - xI*yI) + sR ---
   // Nota: Prendiamo solo gli N bit bassi dei prodotti per le somme successive
   subtractor_m #(N) subR (
       .sub1(pRR[N-1:0]), 
       .sub2(pII[N-1:0]), 
       .diff(sub_res), 
       .ovf(ovf1)
   );
   
   adder_m #(N) addR (
       .add1(sub_res), 
       .add2(sR), 
       .sum(outR), 
       .ovf(ovf2)
   );

   // --- 3. Calcolo Parte Immaginaria: (xR*yI + xI*yR) + sI ---
   adder_m #(N) addI_prod (
       .add1(pRI[N-1:0]), 
       .add2(pIR[N-1:0]), 
       .sum(add_res), 
       .ovf(ovf3)
   );
   
   adder_m #(N) addI_final (
       .add1(add_res), 
       .add2(sI), 
       .sum(outI), 
       .ovf(ovf4)
   );

   // --- 4. Gestione Overflow ---
   // Uniamo tutti gli overflow matematici
   assign math_ovf = ovf1 | ovf2 | ovf3 | ovf4;

   // Modulo di controllo (Verifica bit di guardia e ovf matematico)
   overflow_m #(N) ovf_checker (
       .ovf_math(math_ovf),
       .accR(outR),
       .accI(outI),
       .ovf_out(current_ovf) // Uscita combinatoria
   );

   // Registro Set-Reset (Memoria dell'errore)
   setreset_m sr_mem (
       .clock(clk),
       .r(reset),
       .s(current_ovf),
       .ovf(ovf_sticky)
   );

endmodule