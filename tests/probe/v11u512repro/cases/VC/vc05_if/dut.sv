module top(input logic [3:0] a, b, output logic y);
  always_comb if ({a, b}[3]) y = 1; else y = 0;
endmodule
