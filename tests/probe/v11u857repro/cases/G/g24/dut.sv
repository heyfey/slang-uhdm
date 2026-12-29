module top(input a, c, output y, z);
  not (strong0, strong1) #(1:2:3) n0 (y, a);
  assign z = a;
endmodule
