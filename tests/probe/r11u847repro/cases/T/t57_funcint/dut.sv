package pk;
  typedef int t_t;
endpackage

module top (input logic d, output logic q);
  function automatic logic f(logic a);
    pk::t_t x;
    x = a;
    return x[0];
  endfunction
  assign q = f(d);
endmodule
