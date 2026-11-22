package p;
  function automatic void f;
    inout int a;
    int k = a;
    a = k + 1;
  endfunction
endpackage
package q;
  import p::*;
endpackage
module top; endmodule
