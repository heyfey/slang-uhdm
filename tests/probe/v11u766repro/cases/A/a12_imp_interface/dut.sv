package pk;
  typedef struct packed {
    logic a;
    logic b;
  } s_t;
  parameter s_t P[2] = '{
    '{a: 1'b0, b: 1'b1},
    '{a: 1'b1, b: 1'b0}
  };
endpackage
module mb (input logic [1:0] i, output logic o);
  function automatic logic f(pk::s_t x);
    return x.a;
  endfunction
  assign o = f(i);
endmodule
module md (input logic [1:0] i, output logic o);
  function automatic logic g(pk::s_t   x);
    return x.a;
  endfunction
  assign o = g(i);
endmodule
interface mc import pk::*; (input logic i);
  logic o;
  assign o = i;
endinterface
module top (input logic [1:0] i, output logic [2:0] o);
  mb u_mb (.i(i), .o(o[0]));
  mc u_mc (.i(i[0]));
  assign o[1] = u_mc.o;
  md u_md (.i(i), .o(o[2]));
endmodule
