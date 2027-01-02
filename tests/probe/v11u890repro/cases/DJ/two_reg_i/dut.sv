module top(input a, output b);
  reg iv = 1'b1;
  buf #(iv, 2) g (b, a);
endmodule
