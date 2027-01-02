module top(input a, output b);
  integer iv = 1;
  wire [3:0] wn;
  assign #(iv,wn) b = a;
endmodule
