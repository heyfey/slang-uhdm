package pk;
  typedef enum logic [1:0] {A, B, C} s_t;
  parameter s_t P = A;
endpackage
package pk2;
  import pk::*;
  parameter int Q = 1;
endpackage
module m(output logic o);
  pk::s_t v [2];
  assign v[0] = pk::A;
  assign v[1] = pk::A;
  assign o = 1'b0;
endmodule
module top(output logic o);
  m u(.o(o));
endmodule
