package p;
  parameter type PT = logic [2:0];
  localparam int W = 5;
  PT x;
  logic [W-1:0] y;
  bit [W:0] z = '0;
endpackage
import p::*;
module top;
  initial x = 0;
endmodule
