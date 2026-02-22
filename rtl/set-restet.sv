module setreset_m (
   input logic clock,
   input logic     r,
   input logic     s,
  output logic   ovf
);

  always_ff @(posedge clock) begin 
    if (r == 1) ovf <= 'b0; else
    if (s == 1) ovf <= 'b1;
  end

endmodule