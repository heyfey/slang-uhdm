package pk;
  typedef struct packed {
    logic a;
    logic [2:0] b;
  } s_t;
  parameter s_t P = '0;
endpackage
package pk2;
  import pk::*;
  parameter int Q = 1;
endpackage
package pk3;
  import pk2::*;
  parameter int R = 2;
endpackage
module m(output logic o);
  pk::s_t v [2];
  assign v[0] = '0;
  assign v[1] = '0;
  assign o = 1'b0;
endmodule
module top(output logic o);
  m u(.o(o));
endmodule
