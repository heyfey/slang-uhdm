package p;
  parameter int W = 8;
  function automatic int pf(int a = W);
    return a;
  endfunction
endpackage
package q;
  import p::*;
endpackage
module top;
  import q::*;
endmodule
