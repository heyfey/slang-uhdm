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
module m(input pk::s_t v [2], output logic o);
  assign o = v[0].a;
endmodule
module top(input pk::s_t v [2], output logic o);
  m u(.v(v), .o(o));
endmodule
