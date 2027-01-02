module top(input a, output b);
  parameter P = 3;
  integer iv = P;
  buf #(iv, 2) g (b, a);
endmodule
