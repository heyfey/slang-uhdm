package p;
  function automatic int f;
    input int a;
    real r = 1.5;
    f = a;
  endfunction
endpackage
package q;
  import p::*;
endpackage
module top; endmodule
