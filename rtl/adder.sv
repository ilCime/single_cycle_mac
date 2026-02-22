module adder_m #( parameter N = 8 ) (
  input logic signed [ N - 1 : 0 ] add1_i,
  input logic signed [ N - 1 : 0 ] add2_i,
  output logic signed [ N - 1 : 0 ] sum_o,
  output logic               ovf_o );

   logic signed [ N - 1 : 0 ] iSum_d;     // internal sum
   always_comb begin
       iSum_d = add1_i + add2_i;
       ovf_o = 0;
      
      if ( ((add1_i > 0) && (add2_i > 0) && (iSum_d < 0)) ||
           ((add1_i < 0) && (add2_i < 0) && (iSum_d > 0))) ovf_o = 1;
      sum_o = iSum_d;
   end

endmodule