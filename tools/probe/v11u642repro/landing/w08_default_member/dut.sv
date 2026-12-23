module dut (input logic s, output logic [63:0] o);
  typedef struct packed { logic [63:0] x; logic [63:0] y; } q_t;
  localparam q_t P = '{default: 64'(3)};
  assign o = s ? P.x : P.y;
endmodule
