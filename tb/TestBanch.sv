`timescale 1ns/1ns

module tb_complex_mac();

   parameter N = 8;

   logic                clk;
   logic                reset;
   logic signed [N-1:0] xR, xI; 
   logic signed [N-1:0] yR, yI; 
   logic signed [N-1:0] sR, sI; 
   logic signed [N-1:0] outR, outI; 
   logic                ovf_sticky;

   // DUT (Device Under Test)
   complex_mac_m #(N) dut (
       .clk(clk), .reset(reset),
       .xR(xR), .xI(xI), 
       .yR(yR), .yI(yI), 
       .sR(sR), .sI(sI), 
       .outR(outR), .outI(outI), 
       .ovf_sticky(ovf_sticky)
   );

   always #5 clk = ~clk;

   initial begin
      // --- QUESTE RIGHE SERVONO PER GTKWAVE ---
      $dumpfile("waves.vcd");       
      $dumpvars(0, tb_complex_mac); 
      // ----------------------------------------

      // Inizializzazione
      clk = 0; reset = 1;
      xR = 0; xI = 0; yR = 0; yI = 0; sR = 0; sI = 0;

      $monitor("Time:%0t | Out:%d+j%d | OVF:%b", $time, outR, outI, ovf_sticky);

      #20 reset = 0;

      // TEST 1
      #10; xR = 2; xI = 1; yR = 1; yI = 1; sR = 0; sI = 0;

      // TEST 2
      #20; sR = 10; sI = 5;

      // TEST 3 
      #20; xR = 100; xI = 0; yR = 2; yI = 0; sR = 0; sI = 0;

      // TEST 4 
      // L'uscita ovf_sticky DEVE rimanere 1 
      #20; xR = 1; yR = 1;

      // TEST 5 (Reset)
      #20; reset = 1;
      #10 reset = 0;

      #20 $finish;
   end
endmodule