package p;
  function automatic int f;
    input int a;
    int k = a + 1;
    static int s = 5;
    f = k + s;
  endfunction
endpackage
package q;
  import p::*;
  export p::*;
endpackage
package r;
  import q::*;
  export q::*;
endpackage
package s;
  import r::*;
endpackage
module top; endmodule
