package p;
  function automatic int f(int a);
    int k = a;
    return k;
  endfunction
endpackage
package q;
  import p::*;
endpackage
module top; endmodule
