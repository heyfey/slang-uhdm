package pt;
  parameter int LW = 64;
  typedef logic [$clog2(LW):0] cnt_t;
  function automatic logic [6:0] ones(input int a);
    automatic cnt_t c;
    c = a;
    return c;
  endfunction
endpackage
module top import pt::*; (input int a, output logic [6:0] n0);
  assign n0 = ones(a);
endmodule
