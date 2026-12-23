package p;
  function automatic int f;
    input int a;
    int x = 1, y = 2, z;
    f = a;
  endfunction
endpackage
package q;
  import p::*;
endpackage
module top; endmodule
