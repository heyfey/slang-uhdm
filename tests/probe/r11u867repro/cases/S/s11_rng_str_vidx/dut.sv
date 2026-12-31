module top(input clk, output o);
  parameter [4*8-1:0] p = "_--_";
  integer t = 0;
  always @(posedge clk) t <= t + 1;
  assign o = p[8*(3-t) +: 8] == "-";
endmodule
