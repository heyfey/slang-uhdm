module top(output [3:0] o);
  parameter A_ONE = '1;
  parameter [3:0] A_W4 = A_ONE;
  assign o = A_W4;
endmodule
