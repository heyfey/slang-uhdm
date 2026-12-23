package p;
  function automatic int g(int z); return z; endfunction
  function automatic int f;
    input int a;
    int x = g(a);
    f = x;
  endfunction
endpackage
package q;
  import p::*;
endpackage
module top; endmodule
