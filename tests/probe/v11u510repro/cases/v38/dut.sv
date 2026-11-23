module top #(parameter type T = logic [3:0]) (input logic clk, input logic [7:0] d, output logic [7:0] q);
  T [1:0] r;
  always_ff @(posedge clk) r <= d;
  assign q = r;
endmodule
