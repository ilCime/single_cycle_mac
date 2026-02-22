module overflow_m #( parameter N = 8 ) (
   input logic                     ovf_math,
   input logic signed [ N - 1 : 0 ] accR,
   input logic signed [ N - 1 : 0 ] accI,
   output logic                    ovf_out
);

   logic [4:0] guardR, guardI;
   logic condR, condI;

 
   assign guardR = accR[N-1 : N-5];
   assign guardI = accI[N-1 : N-5];

   always_comb begin
     
      
      condR = (&guardR) || (~|guardR);
      condI = (&guardI) || (~|guardI);

      
      ovf_out = ovf_math || (!condR) || (!condI);
   end

endmodule