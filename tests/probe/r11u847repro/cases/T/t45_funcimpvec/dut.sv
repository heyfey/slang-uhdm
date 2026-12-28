package pk;
  typedef logic [3:0] t_t;
endpackage

module top import pk::*; (input logic d, output logic q);
  function automatic logic f(logic a);
    t_t x;
    x = a;
    return x;
  endfunction
  assign q = f(d);
endmodule
