package pt;
  parameter int LW = 64;
  typedef logic [$clog2(LW):0] cnt_t;
  function automatic cnt_t ones(input int a);
    return a;
  endfunction
endpackage
module top import pt::*; (input int a, output cnt_t n0);
  assign n0 = ones(a);
endmodule
