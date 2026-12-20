package pk;
  typedef struct packed {
    logic a;
    logic [2:0] b;
  } s_t;
  parameter s_t P = '0;
endpackage
module ma(output logic o);
  import pk::*;
  function automatic logic f_ma(pk::s_t x);
    return x == x;
  endfunction
  assign o = 1'b0;
endmodule
module mb(output logic o);
  import pk::*;
  function automatic pk::s_t g_mb(logic z);
    return '0;
  endfunction
  assign o = 1'b0;
endmodule
module top(output logic [1:0] o);
  ma u0(.o(o[0]));
  mb u1(.o(o[1]));
endmodule
