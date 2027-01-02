module top(input a, output b);
  logic [3:0] iv;
  buf #(iv, 2) g (b, a);
endmodule
