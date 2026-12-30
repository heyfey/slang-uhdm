package p;
  localparam int K = 5;
endpackage
module top(input int x, output int z);
  assign z = x matches p::K ? 0 : 2;
endmodule
