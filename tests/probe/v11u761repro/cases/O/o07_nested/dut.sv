package pk;
  typedef struct packed {
    logic a;
    logic [2:0] b;
  } s_t;
  parameter s_t P = '0;
endpackage
module mb(output logic o);
  import pk::*;
  function automatic logic f_mb(pk::s_t x);
    return x == x;
  endfunction
  assign o = 1'b0;
endmodule
module ma(output logic o);
  import pk::*;
  module zz(output logic q);
    function automatic logic f_zz(pk::s_t x);
      return x == x;
    endfunction
    assign q = 1'b0;
  endmodule
  zz uz(.q(o));
endmodule
module top(output logic [1:0] o);
  mb u0(.o(o[0]));
  ma u1(.o(o[1]));
endmodule
