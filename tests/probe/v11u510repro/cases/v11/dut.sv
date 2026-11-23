module top #(parameter type T = logic [3:0]) (input logic clk, input T [1:0] d, output var T [1:0] q);
  always_ff @(posedge clk) q <= d;
endmodule
