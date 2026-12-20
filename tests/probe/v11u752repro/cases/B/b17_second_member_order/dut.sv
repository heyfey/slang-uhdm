package pk; typedef logic [3:0] mubi_t; typedef enum logic [1:0] {EA, EB} en_t; typedef struct packed { logic [1:0] x; } in_t; endpackage
module m import pk::*; (output logic [3:0] o);
  typedef struct packed { logic b; mubi_t f; mubi_t g; } s_t;
  s_t v;
  assign o = v.g;
endmodule
module top(output logic [3:0] o); m u(.o(o)); endmodule
