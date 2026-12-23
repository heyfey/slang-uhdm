package p;
  function automatic int f;
    input int a;
    int k = a + 1;
    f = k;
  endfunction
endpackage
package q;
  import p::f;
  export p::f;
endpackage
package r;
  import q::*;
  export q::f;
endpackage
package s;
  import r::f;
endpackage
module top; endmodule
