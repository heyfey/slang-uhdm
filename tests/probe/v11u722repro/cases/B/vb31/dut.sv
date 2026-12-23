module m #(parameter int P = 3) (input logic clk, input logic [7:0] d, output logic [7:0] q);
  for (genvar k = 0; k < 2; k++) begin : g
    logic [7:0] x;
    assign x = d;
    always_comb begin if (P > 1) $display("a"); end
  end
  assign q = g[0].x;
endmodule
module top (input logic clk, input logic [7:0] d, output logic [7:0] q0, q1);
  m u0 (.clk(clk), .d(d), .q(q0));
  m #(.P(5)) u1 (.clk(clk), .d(d), .q(q1));
endmodule
