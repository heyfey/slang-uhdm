package pk;
  typedef logic t_t;
endpackage

package pf;
  function automatic logic f(logic a);
    pk::t_t x;
    x = a;
    return x;
  endfunction
endpackage

module top (input logic d, output logic q);
  assign q = pf::f(d);
endmodule
