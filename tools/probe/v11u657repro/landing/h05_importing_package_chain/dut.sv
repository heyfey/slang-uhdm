package pk;
  typedef struct packed { logic [3:0] a; logic [2:0] b; } base_t;
  typedef base_t alias_t;
  typedef logic [4:0] vec_t;
  typedef vec_t valias_t;
endpackage
package pq;
  import pk::*;
  typedef alias_t far_t;
endpackage
module top(output logic o);
  import pq::*;
  logic [$bits(pq::far_t)-1:0] x;
  logic [$bits(pk::alias_t)-1:0] y;
  assign o = x[0] ^ y[1];
endmodule
