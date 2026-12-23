package pk;
  typedef struct packed { logic [3:0] a; logic [2:0] b; } base_t;
  typedef base_t alias_t;
  typedef logic [4:0] vec_t;
  typedef vec_t valias_t;
  typedef enum logic [1:0] { E0, E1, E2 } en_t;
  typedef en_t ealias_t;
endpackage
module wr(input logic [6:0] d, output logic [1:0] o);
  for (genvar i = 0; i < 2; i++) begin : g
    pk::alias_t s;
    assign s = d;
    assign o[i] = s.a[i];
  end
  pk::alias_t body;
  assign body = ~d;
endmodule
module top(input logic [6:0] d, output logic [1:0] a, output logic [1:0] b);
  wr u1 (.d(d), .o(a));
  wr u2 (.d(~d), .o(b));
endmodule
