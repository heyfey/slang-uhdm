package pk;
  typedef struct packed { logic [3:0] a; logic [2:0] b; } base_t;
  typedef base_t alias_t;
  typedef logic [4:0] vec_t;
  typedef vec_t valias_t;
  typedef enum logic [1:0] { E0, E1, E2 } en_t;
  typedef en_t ealias_t;
endpackage
module ch(input logic [$bits(pk::alias_t)-1:0] d, output logic q);
  assign q = d[0];
endmodule
module top(input logic [6:0] d, output logic [4:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    ch c (.d(d), .q(o[i]));
  end
  ch c1 (.d(d), .q(o[3]));
  ch c2 (.d(~d), .q(o[4]));
endmodule
