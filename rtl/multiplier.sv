module multiplier_m #( parameter N = 8 ) (
   input logic signed [     N - 1 : 0 ] fact1,
   input logic signed [     N - 1 : 0 ] fact2,
  output logic signed [ 2 * N - 1 : 0 ]  prod
  // Non serve comando per l'overflow perché abbiamo max 127*127 (2^7*2^7)=16.129 < 2^15, quindi
  // ci stiamo dentro.
);

   always_comb begin
      prod = fact1 * fact2;
   end

endmodule