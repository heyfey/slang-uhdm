logic [3:0] cnt;
module top(input logic clk, output logic [3:0] o);
  always_ff @(posedge clk) cnt <= cnt + 1;
  assign o = cnt;
endmodule
