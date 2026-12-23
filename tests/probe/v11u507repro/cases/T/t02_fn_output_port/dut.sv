package p;
  function automatic void f;
    input int a;
    output int b;
    int k = a;
    b = k;
  endfunction
endpackage
package q;
  import p::*;
endpackage
module top; endmodule
