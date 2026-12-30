module top;
  logic [7:0] a, x;
  initial #($my_f(1)) x = a;
endmodule
