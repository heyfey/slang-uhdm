module top(input a, output b);
  reg [3:0] iv = 2;
  buf #(iv) g (b, a);
endmodule
