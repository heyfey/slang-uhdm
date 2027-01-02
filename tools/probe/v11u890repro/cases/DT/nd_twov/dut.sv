module top(input a, output b);
  integer iv = 1;
  wire [3:0] wn;
  wire #(iv,wn) w = a;
  assign b = w;
endmodule
