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
module mf (input logic [1:0] i, output logic o);
  function automatic logic h(pk::s_t  x);
    return x.a;
  endfunction
  assign o = h(i);
endmodule
module me import pk::*; (input logic i, output logic o);
  assign o = i;
endmodule
module top (input logic [1:0] i, output logic [3:0] o);
  mb u_mb (.i(i), .o(o[0]));
  me u_me (.i(i[0]), .o(o[1]));
  md u_md (.i(i), .o(o[2]));
  mf u_mf (.i(i), .o(o[3]));
endmodule
