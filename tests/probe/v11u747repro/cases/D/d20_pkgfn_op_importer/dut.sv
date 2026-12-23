package p;
  parameter int W = 8;
  function automatic int pf(int a = W + 1);
    return a;
  endfunction
endpackage
module top;
  import p::*;
endmodule
