package p;
  function automatic logic [3:0] f (int x, logic [3:0] y = 4'd3); return x + y; endfunction
  function automatic int c (int x); return f(x); endfunction
endpackage
module sub(input int a, output int z);
  assign z = a;
endmodule
module top(input int a, output int z1, output int z2);
  sub u1(a, z1);
  sub u2(a, z2);
endmodule
