module top(input logic a, b, output logic y);
  always_comb if (a <-> b) y = 1; else y = 0;
endmodule
