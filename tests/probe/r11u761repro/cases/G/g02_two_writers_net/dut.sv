package pk;
  typedef struct packed {
    logic a;
    logic [2:0] b;
  } s_t;
  parameter s_t P = '0;
endpackage
module m0(output logic o);
  import pk::*;
  assign o = 1'b0;
endmodule
module ma(output logic o);
  import pk::*;
  function automatic logic f_ma(pk::s_t x);
    return x == x;
  endfunction
  assign o = 1'b0;
endmodule
module mb(output logic o);
  import pk::*;
  function automatic logic f_mb(pk::s_t x);
    return x == x;
  endfunction
  assign o = 1'b0;
endmodule
module mc(output logic o);
  import pk::*;
  pk::s_t v [2];
  assign v[0] = '0;
  assign v[1] = '0;
  assign o = 1'b0;
endmodule
module top(output logic [3:0] o);
  import pk::*;
  m0 u0(.o(o[0]));
  ma u1(.o(o[1]));
  mb u2(.o(o[2]));
  mc u3(.o(o[3]));
endmodule
