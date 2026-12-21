package q;
  function automatic int f (int x, int y = 3); return x + y; endfunction
endpackage
package r;
  function automatic int d (int x); return q::f(x); endfunction
endpackage
package p;
  function automatic int c (int x); return q::f(x); endfunction
endpackage
module top(input int a, output int z);
  assign z = a + r::d(a);
endmodule
