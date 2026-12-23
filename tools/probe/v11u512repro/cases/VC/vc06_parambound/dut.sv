module top #(parameter int W = 4)(input logic [W-1:0] a, b, output logic [W-1:0] y);
  assign y = {a, b}[W+1:2];
endmodule
