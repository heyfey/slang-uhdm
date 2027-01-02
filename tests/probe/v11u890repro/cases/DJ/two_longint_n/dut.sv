module top(input a, output b);
  longint iv;
  buf #(iv, 2) g (b, a);
endmodule
