package p;
  function automatic int f;
    input int a;
    int x = a;
    f = a;
  endfunction
endpackage
package q;
  import p::*;
endpackage
module top; endmodule
