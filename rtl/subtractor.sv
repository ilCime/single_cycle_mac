`timescale  1ns/1ns

module subtractor_m #( parameter N = 8 ) (
   input logic signed [ N - 1 : 0 ] sub1,
   input logic signed [ N - 1 : 0 ] sub2,
  output logic signed [ N - 1 : 0 ] diff,
  output logic                ovf                   // per overflow
);

   logic signed [ N - 1 : 0 ] iDiff;
   always_comb begin
      iDiff = sub1 - sub2;
      diff = iDiff;
      ovf = 0;
      
      if (((sub1 > 0) && (sub2 < 0) && (iDiff < 0)) ||
          ((sub1 < 0) && (sub2 > 0) && (iDiff > 0))) ovf = 1;
   end


endmodule