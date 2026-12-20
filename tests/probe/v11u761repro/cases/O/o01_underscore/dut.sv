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
module m_b(output logic o);
  import pk::*;
  function automatic logic f_m_b(pk::s_t x);
    return x == x;
  endfunction
  assign o = 1'b0;
endmodule
module top(output logic [1:0] o);
  mb u0(.o(o[0]));
  m_b u1(.o(o[1]));
endmodule
