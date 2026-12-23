package pk; typedef logic [3:0] mubi_t; typedef enum logic [1:0] {EA, EB} en_t; typedef struct packed { logic [1:0] x; } in_t; endpackage
class C;
  typedef struct packed { pk::mubi_t f; logic b; } s_t;
  s_t v;
endclass
module top(output logic [3:0] o); C c; assign o = '0; endmodule
