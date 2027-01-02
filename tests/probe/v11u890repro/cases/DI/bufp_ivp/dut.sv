module top(input a, output b);
  parameter P = 3;
  integer iv = P;
  buf #(iv) g (b, a);
endmodule
