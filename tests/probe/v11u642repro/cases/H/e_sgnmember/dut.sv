module dut (input logic s, output logic signed [63:0] o);
  typedef struct packed { logic signed [63:0] x; logic signed [63:0] y; } q_t;
  localparam q_t P = '{x: 64'(-9), y: 64'(2)};
  assign o = s ? P.x : P.y;
endmodule
