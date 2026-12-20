package pk;
  typedef struct packed {
    logic a;
    logic [2:0] b;
  } s_t;
  parameter s_t P = '0;
endpackage
module ma(output logic o);
  import pk::*;
  function automatic logic f_ma(s_t x);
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
  assign o = 1'b0;
endmodule
module top(output logic [2:0] o);
  import pk::*;
  ma u0(.o(o[0]));
  mb u1(.o(o[1]));
  mc u2(.o(o[2]));
endmodule
