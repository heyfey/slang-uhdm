package p;
  function automatic int f;
    input int a;
    int u;
    int x = 4;
    int w;
    f = a;
  endfunction
endpackage
package q;
  import p::*;
endpackage
module top; endmodule
