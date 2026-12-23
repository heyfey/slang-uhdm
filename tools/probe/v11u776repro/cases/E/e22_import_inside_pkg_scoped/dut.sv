package q;
  function automatic int f (int x, int y = 3); return x + y; endfunction
endpackage
package p;
  import q::*;
  function automatic int c (int x); return q::f(x); endfunction
endpackage
module top(input int a, output int z);
  assign z = a;
endmodule
