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
package pk2;
  import pk::*;
  parameter int W = 2;
endpackage
module mb (input logic [1:0] i, output logic o);
  function automatic logic f(pk::s_t x);
    return x.a;
  endfunction
  assign o = f(i);
endmodule
module mz (input logic i, output logic o);
  import pk2::*;
  assign o = i;
endmodule
module top (input logic [1:0] i, output logic [1:0] o);
  mb ub (.i(i), .o(o[0]));
  mz uz (.i(i[1]), .o(o[1]));
endmodule
