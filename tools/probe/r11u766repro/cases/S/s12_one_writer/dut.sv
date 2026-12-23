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
  function automatic logic g(logic [1:0] y);
    return y[0];
  endfunction
  assign o = g(i);
endmodule
module ma import pk::*; (input logic i, output logic o);
  assign o = i;
endmodule
module mc import pk::*; (input logic i, output logic o);
  assign o = i;
endmodule
module me import pk::*; (input logic i, output logic o);
  assign o = i;
endmodule
module top import pk::*; (input logic [1:0] i, output logic [4:0] o);
  ma ua (.i(i[0]), .o(o[0]));
  mb ub (.i(i), .o(o[1]));
  mc uc (.i(i[1]), .o(o[2]));
  md ud (.i(i), .o(o[3]));
  me ue (.i(i[0]), .o(o[4]));
endmodule
