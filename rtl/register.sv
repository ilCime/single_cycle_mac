`timescale  1ns/1ns

module register_m #( parameter N = 8 ) (
   input logic clk,
   input logic reset,
   input logic [ N - 1 : 0 ] inputVal,
  output logic [ N - 1 : 0 ] outputVal
);

// prendiamo un segnale sincrono, sul fronte di salita del clock, se 1 l'output viene azzerato, altrimenti il registro memorizza l'input
   always_ff @ (posedge clk) begin
      if (reset == 1) outputVal <= 'b0;     // qualunque numero di bit (dimensione della parola) li mette a 0
      else           outputVal <= inputVal;
   end


endmodule