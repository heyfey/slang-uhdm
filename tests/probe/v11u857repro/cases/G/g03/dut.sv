module top(input a, c, output y, z);
  bufif1 #(1:2:3, 4:5:6) b0 (y, a, c);
  assign z = a;
endmodule
