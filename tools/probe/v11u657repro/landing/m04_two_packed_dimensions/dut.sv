package pk;
  typedef struct packed { logic [3:0] a; logic [2:0] b; } base_t;
  typedef base_t alias_t;
  typedef logic [4:0] vec_t;
  typedef vec_t valias_t;
  typedef enum logic [1:0] { E0, E1, E2 } en_t;
  typedef en_t ealias_t;
endpackage
module top(output logic o);
  logic [$bits(pk::valias_t)-1:0][$bits(pk::alias_t)-1:0] x;
  assign o = x[1][2];
endmodule
