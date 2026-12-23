// § anyPatternVar511
module top(input logic [3:0] d, output logic [3:0] y);
  always_comb if (d matches .*) y = d; else y = 0;
endmodule
