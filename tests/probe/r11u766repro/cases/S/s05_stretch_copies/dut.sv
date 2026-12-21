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
module mc import pk::*; (input logic i, output logic o);
  s_t arr [2];
  assign arr[0] = {i, i};
  assign arr[1] = {i, ~i};
  assign o = arr[0].a ^ arr[1].b;
endmodule
module mz import pk::*; (input logic i, output logic o);
  assign o = i;
endmodule
module top import pk::*; (input logic [1:0] i, output logic [2:0] o);
  mb ub (.i(i), .o(o[0]));
  mc uc (.i(i[0]), .o(o[1]));
  mz uz (.i(i[1]), .o(o[2]));
endmodule
