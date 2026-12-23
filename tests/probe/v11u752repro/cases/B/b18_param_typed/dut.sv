package pk; typedef logic [3:0] mubi_t; typedef enum logic [1:0] {EA, EB} en_t; typedef struct packed { logic [1:0] x; } in_t; endpackage
module m import pk::*; (output logic [3:0] o);
  typedef struct packed { mubi_t f; logic b; } s_t;
  localparam s_t P = '{f: 4'h3, b: 1'b0};
  assign o = P.f;
endmodule
module top(output logic [3:0] o); m u(.o(o)); endmodule
