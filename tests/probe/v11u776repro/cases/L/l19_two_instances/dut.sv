module sub(input int a, output int z);
  function automatic int f (int x, int y = 3); return x + y; endfunction
  assign z = (f(a));
endmodule
module top(input int a, output int z1, output int z2);
  sub u1(a, z1);
  sub u2(a, z2);
endmodule
