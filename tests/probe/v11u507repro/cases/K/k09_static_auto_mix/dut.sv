package p;
  function automatic int f;
    input int a;
    static int s0 = 7;
    automatic int a0 = a;
    int b0 = 3;
    f = a;
  endfunction
endpackage
package q;
  import p::*;
endpackage
module top; endmodule
