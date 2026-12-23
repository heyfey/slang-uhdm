module top #(parameter int W = 5) (input logic en, output logic [W-1:0] y);
  always_comb foreach (y[k]) y[k] = en;
endmodule
