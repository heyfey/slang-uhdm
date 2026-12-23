package p;
  parameter int W = 8;
  function automatic int pf(int a = W);
    return a;
  endfunction
endpackage
module top(output int y);
  import p::*;
  assign y = pf();
endmodule
