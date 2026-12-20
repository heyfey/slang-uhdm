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
interface zi(output logic o);
  import pk::*;
  function automatic logic f_zi(pk::s_t x);
    return x == x;
  endfunction
  assign o = 1'b0;
endinterface
module mc(output logic o);
  import pk::*;
  assign o = 1'b0;
endmodule
module top(output logic [2:0] o);
  import pk::*;
  mb u0(.o(o[0]));
  zi u1(.o(o[1]));
  mc u2(.o(o[2]));
endmodule
