package pk; typedef logic [3:0] mubi_t; typedef enum logic [1:0] {EA, EB} en_t; typedef struct packed { logic [1:0] x; } in_t; endpackage
package pk2; import pk::mubi_t; export pk::mubi_t; endpackage
module m import pk2::*; (output logic [3:0] o);
  typedef struct packed { mubi_t f; logic b; } s_t;
  s_t v;
  assign o = v.f;
endmodule
module top(output logic [3:0] o); m u(.o(o)); endmodule
