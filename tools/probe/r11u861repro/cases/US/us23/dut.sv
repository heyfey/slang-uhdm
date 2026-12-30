module top;
  logic [7:0] a, y;
  always_comb y = a + $my_f(a);
endmodule
