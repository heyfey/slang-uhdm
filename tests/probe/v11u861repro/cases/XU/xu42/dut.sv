module top;
  logic [7:0] a, x;
  initial #($clog2(1)) x = a;
endmodule
