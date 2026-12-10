package pk;
  typedef struct packed { logic [3:0] a; logic [2:0] b; } base_t;
  typedef base_t alias_t;
endpackage
module ch(input logic [6:0] d, output logic q);
  import pk::*;
  wire [$bits(pk::alias_t)-1:0] m = ~d;
  assign q = m[0];
endmodule
module top(input logic [6:0] d, output logic [3:0] o);
  for (genvar i = 0; i < 2; i++) begin : g
    ch c (.d(d), .q(o[i]));
  end
  ch c1 (.d(d), .q(o[2]));
  ch c2 (.d(~d), .q(o[3]));
endmodule
