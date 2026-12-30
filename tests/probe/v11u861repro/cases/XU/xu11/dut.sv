module top;
  logic [7:0] a;
  initial assert ($my_f(a)) else $error("x");
endmodule
