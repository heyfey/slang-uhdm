module top #(parameter int W = 4, parameter int D = 4)(input logic [1:0] a, output logic [2:0] y);
  for (genvar i = 0; i < 3; i++) begin : g
    bit [W-1:0] m [D-1:0];
    assign y[i] = ^m[a];
  end
endmodule
