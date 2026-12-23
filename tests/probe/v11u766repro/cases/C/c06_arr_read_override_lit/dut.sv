package pk;
  typedef struct packed {
    logic a;
    logic b;
  } s_t;
  parameter s_t P[2] = '{
    '{a: 1'b0, b: 1'b1},
    '{a: 1'b1, b: 1'b0}
  };
  parameter s_t Q[2] = '{
    '{a: 1'b1, b: 1'b1},
    '{a: 1'b0, b: 1'b0}
  };
endpackage
module mb (input logic [1:0] i, output logic o);
  function automatic logic f(pk::s_t x);
    return x.a;
  endfunction
  assign o = f(i);
endmodule
module mc import pk::*; #(parameter s_t T [2] = P) (input logic i, output logic o);
  assign o = i ^ T[1].a;
endmodule
module top (input logic [1:0] i, output logic [1:0] o);
  mb u_mb (.i(i), .o(o[0]));
  mc #(.T('{'{a: 1'b1, b: 1'b1}, '{a: 1'b1, b: 1'b1}})) u_mc (.i(i[0]), .o(o[1]));
endmodule
