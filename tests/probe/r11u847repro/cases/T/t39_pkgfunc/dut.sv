package pk;
  typedef logic t_t;
  function automatic logic f(logic a);
    t_t x;
    x = a;
    return x;
  endfunction
endpackage

module top (input logic d, output logic q);
  assign q = pk::f(d);
endmodule
