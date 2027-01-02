module top(input clk, input [3:0] d, output [3:0] q);
  (* dont_touch = "true" *) reg [3:0] r = 4'd0;
  always @(posedge clk) r <= d;
  assign q = r;
endmodule
