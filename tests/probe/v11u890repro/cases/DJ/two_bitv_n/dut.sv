module top(input a, output b);
  bit [3:0] iv;
  buf #(iv, 2) g (b, a);
endmodule
