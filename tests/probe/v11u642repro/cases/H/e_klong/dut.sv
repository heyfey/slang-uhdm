module dut (input logic s, output logic [63:0] o);
  localparam longint K = -1;
  typedef struct packed { logic [63:0] x; logic [63:0] y; } q_t;
  localparam q_t P = '{x: 64'(K), y: 64'(2)};
  assign o = s ? P.x : P.y;
endmodule
