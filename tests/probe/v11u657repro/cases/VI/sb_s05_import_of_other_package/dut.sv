package pk;
  typedef struct packed { logic [3:0] a; logic [2:0] b; } base_t;
  typedef base_t alias_t;
  typedef logic [4:0] vec_t;
  typedef vec_t valias_t;
  typedef enum logic [1:0] { E0, E1, E2 } en_t;
  typedef en_t ealias_t;
endpackage
package other;
  typedef logic [1:0] o_t;
endpackage
module top(output logic o);
  import other::*;
  logic [$bits(pk::alias_t)-1:0] y;
  assign o = y[1];
endmodule
