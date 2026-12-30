module top;
  logic [7:0] a;
  initial $my_t(a ? 1 : 0, {a, a}, a[3 +: 2]);
endmodule
