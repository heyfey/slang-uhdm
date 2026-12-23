package p;
  parameter int W = 8;
  function automatic int pf(int a = W);
    return a;
  endfunction
endpackage
module sub;
  import p::*;
endmodule
module top;
  import p::*;
  sub u1();
  sub u2();
endmodule
