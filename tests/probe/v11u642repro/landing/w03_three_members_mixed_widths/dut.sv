module dut (input logic s, output logic [63:0] o);
  typedef struct packed { logic [63:0] x; logic [31:0] m; logic [63:0] y; } q_t;
  localparam q_t P = '{x: 64'(5), m: 32'(7), y: 64'd2};
  assign o = s ? P.x : P.y;
endmodule
