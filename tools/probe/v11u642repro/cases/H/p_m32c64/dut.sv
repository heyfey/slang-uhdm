package qp;
  typedef struct packed { logic [31:0] x; logic [31:0] y; } q_t;
  localparam q_t P = '{x: 64'(7), y: 32'(2)};
endpackage
module dut (input logic s, output logic [31:0] o);
  assign o = s ? qp::P.x : qp::P.y;
endmodule
