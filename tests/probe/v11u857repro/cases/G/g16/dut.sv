module top(input a, c, output y, z);
  nmos #(1.5) m0 (y, a, c);
  assign z = a;
endmodule
