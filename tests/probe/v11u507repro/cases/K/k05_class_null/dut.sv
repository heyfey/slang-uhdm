package p;
  class c; int v; endclass
  function automatic int f;
    input int a;
    c h = null;
    f = a;
  endfunction
endpackage
package q;
  import p::*;
endpackage
module top; endmodule
