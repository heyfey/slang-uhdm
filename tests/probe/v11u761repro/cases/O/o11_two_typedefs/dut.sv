package pk;
  typedef struct packed {
    logic a;
    logic [2:0] b;
  } s_t;
  typedef struct packed {
    logic [1:0] c;
    logic d;
  } u_t;
  parameter s_t P = '0;
endpackage
module ma(output logic o);
  import pk::*;
  function automatic logic f_ma(pk::s_t x, pk::u_t y);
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
  function automatic logic f_mc(pk::u_t y);
    return y == y;
  endfunction
  assign o = 1'b0;
endmodule
module top(output logic [2:0] o);
  mc u0(.o(o[0]));
  ma u1(.o(o[1]));
  mb u2(.o(o[2]));
endmodule
