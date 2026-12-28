package pk;
  typedef logic t_t;
endpackage

module top (input logic d, output logic q);
  class C;
    function logic f(logic a);
      pk::t_t x;
      x = a;
      return x;
    endfunction
  endclass
  assign q = d;
endmodule
