module top(input a, c, output y, z);
  bufif1 #(1.5, 2, 3) b0 (y, a, c);
  assign z = a;
endmodule
