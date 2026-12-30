module sub(input int x, output int z);
  assign z = x matches 5 ? 0 : 2;
endmodule
module top(input int x, output int z1, z2);
  sub u1(.x(x), .z(z1));
  sub u2(.x(x), .z(z2));
endmodule
