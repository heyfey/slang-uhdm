package p;
  function automatic int f;
    input int a;
    int d[] = '{1, 2};
    f = a;
  endfunction
endpackage
package q;
  import p::*;
endpackage
module top; endmodule
