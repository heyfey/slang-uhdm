module top(input logic clk, input logic [7:0] i, input logic [1:0] s, output logic [7:0] o);
  always_comb o = {4'h0, {$bits(4'h0){1'b1}}};
endmodule
