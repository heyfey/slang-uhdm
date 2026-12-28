package pk;
  typedef logic t_t;
endpackage

module top (input logic d, output logic q);
  function automatic pk::t_t f(pk::t_t a);
    return a;
  endfunction
  assign q = f(d);
endmodule
