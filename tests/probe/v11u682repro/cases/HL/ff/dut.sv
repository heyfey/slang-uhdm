module top(input logic clk, input logic [7:0] i, input logic [1:0] s, output logic [7:0] o);
  always_ff @(posedge clk) o <= $bits(8'h7);
endmodule
