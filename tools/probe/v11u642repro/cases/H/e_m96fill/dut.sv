module dut (input logic s, output logic [95:0] o);
  typedef struct packed { logic [95:0] x; logic [95:0] y; } q_t;
  localparam q_t P = '{x: 96'('1), y: 96'(2)};
  assign o = s ? P.x : P.y;
endmodule
