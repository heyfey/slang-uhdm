module top(input a, output b);
  wire [3:0] iv = 3;
  buf #(iv) g (b, a);
endmodule
