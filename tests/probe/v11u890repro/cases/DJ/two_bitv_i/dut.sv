module top(input a, output b);
  bit [3:0] iv = 4'd1;
  buf #(iv, 2) g (b, a);
endmodule
