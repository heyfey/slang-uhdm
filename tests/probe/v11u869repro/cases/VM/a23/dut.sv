package p;
  localparam int K = 5;
endpackage
module top(input int x, output int z);
  assign z = (x == p::K) ? 0 : 2;
endmodule
