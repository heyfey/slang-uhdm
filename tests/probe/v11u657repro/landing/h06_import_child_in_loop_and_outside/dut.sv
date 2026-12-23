package pk;
  typedef struct packed { logic [3:0] a; logic [2:0] b; } base_t;
  typedef base_t alias_t;
  typedef logic [4:0] vec_t;
  typedef vec_t valias_t;
endpackage
module ch(input logic [$bits(pk::alias_t)-1:0] d, output logic q);
  import pk::alias_t;
  assign q = d[0];
endmodule
module top(input logic [6:0] d, output logic [3:0] o);
  import pk::*;
  for (genvar i = 0; i < 3; i++) begin : g
    ch c (.d(d), .q(o[i]));
  end
  ch c1 (.d(~d), .q(o[3]));
endmodule
