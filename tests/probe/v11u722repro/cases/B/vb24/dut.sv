package pk;
  parameter int PP = 6;
endpackage
module m #(parameter int P = 3) (input logic clk, input logic [7:0] d, output logic [7:0] q);
  function automatic int f(input int a); return a + 1; endfunction
  for (genvar k = 0; k < 2; k++) begin : g
    localparam int GL = P + 2;
    logic [7:0] x;
    always_comb begin x = d; assert (d != 8'h0) else begin if (P > 1) x = 8'h1; end end
  end
  assign q = g[0].x;
endmodule
module top (input logic clk, input logic [7:0] d, output logic [7:0] q0, q1);
  m u0 (.clk(clk), .d(d), .q(q0));
  m #(.P(5)) u1 (.clk(clk), .d(d), .q(q1));
endmodule
