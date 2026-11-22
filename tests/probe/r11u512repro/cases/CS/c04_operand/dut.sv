module top;
  bit [7:0] b, c; bit [4:0] a;
  initial a = {b, c}[9:6] + 1;
endmodule
