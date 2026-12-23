package pk;
  typedef struct packed { logic [3:0] a; logic [2:0] b; } base_t;
  typedef base_t alias_t;
  typedef logic [4:0] vec_t;
  typedef vec_t valias_t;
  typedef enum logic [1:0] { E0, E1, E2 } en_t;
  typedef en_t ealias_t;
endpackage
package pq;
  typedef pk::alias_t far_t;
  typedef far_t farther_t;
endpackage
module top(input logic [$bits(pq::far_t)-1:0] a, input logic [$bits(pq::farther_t)-1:0] b, output logic o);
  assign o = a[0] ^ b[1];
endmodule
