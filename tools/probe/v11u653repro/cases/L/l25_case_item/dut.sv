module top(input logic [7:0] i, output logic o);
  enum logic [7:0] {H1 = 8'hF0, H2} hv;
  assign hv = H1;
  always_comb case (i) H1: o = 1; H2: o = 0; default: o = 0; endcase
endmodule
