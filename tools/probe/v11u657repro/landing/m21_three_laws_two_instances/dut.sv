package pk;
  typedef struct packed { logic [3:0] a; logic [2:0] b; } base_t;
  typedef base_t alias_t;
  typedef logic [4:0] vec_t;
  typedef vec_t valias_t;
  typedef enum logic [1:0] { E0, E1, E2 } en_t;
  typedef en_t ealias_t;
endpackage
module m(input logic [$bits(pk::alias_t)-1:0] d, output logic [7:0] n, output logic o);
  pk::alias_t s;
  assign s = d;
  assign n = $bits(pk::valias_t);
  assign o = s.b[0];
endmodule
module top(input logic [6:0] d, output logic [7:0] n1, output logic [7:0] n2, output logic a, output logic b);
  m u1 (.d(d), .n(n1), .o(a));
  m u2 (.d(~d), .n(n2), .o(b));
endmodule
