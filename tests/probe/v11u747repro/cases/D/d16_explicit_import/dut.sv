package p;
  parameter int W = 8;
  function automatic int pf(int a = W);
    return a;
  endfunction
endpackage
module top;
  import p::pf;
endmodule
