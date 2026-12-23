module child(input logic clk);
  logic [3:0][15:0] pk;
  always_ff @(posedge clk) pk <= pk + 64'd1;
endmodule
module top(input logic clk, output logic [7:0] o);
  child u(.clk(clk));
  assign o = u.pk[3][7:0];
endmodule
