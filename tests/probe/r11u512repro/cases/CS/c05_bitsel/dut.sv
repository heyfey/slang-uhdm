module top;
  bit [7:0] b, c; bit a;
  initial a = {b, c}[9];
endmodule
