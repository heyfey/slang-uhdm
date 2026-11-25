module top #(parameter int R = 3) (input logic clk, input logic [3:0] a, output logic [3:0] o);
  logic [3:0] m [R:0];
  always_ff @(posedge clk) m[0] <= a;
  assign o = m[0];
endmodule
