module top(input a, c, output y, z);
  not #(4'd5) n0 (y, a);
  assign z = a;
endmodule
