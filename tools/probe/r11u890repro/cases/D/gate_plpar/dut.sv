module top(input a, output b);
  localparam L = 3;
  not #(L) g (b, a);
endmodule
