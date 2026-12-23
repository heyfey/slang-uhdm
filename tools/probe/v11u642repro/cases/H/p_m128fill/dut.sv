package qp;
  typedef struct packed { logic [127:0] x; logic [127:0] y; } q_t;
  localparam q_t P = '{x: 128'('1), y: 128'(2)};
endpackage
module dut (input logic s, output logic [127:0] o);
  assign o = s ? qp::P.x : qp::P.y;
endmodule
