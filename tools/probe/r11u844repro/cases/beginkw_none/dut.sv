module top(input [7:0] x, output [7:0] y);
  reg logic;
  always @(*)
    logic = x[0];
  assign y = {7'b0, logic};
endmodule
