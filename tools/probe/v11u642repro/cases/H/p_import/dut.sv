package qp;
  typedef struct packed { logic [63:0] x; logic [63:0] y; } q_t;
  localparam q_t P = '{x: 64'(-1), y: 64'(2)};
endpackage
module dut import qp::*; (input logic s, output logic [63:0] o);
  assign o = s ? P.x : P.y;
endmodule
