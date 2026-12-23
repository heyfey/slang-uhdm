module dut (input logic s, output logic [63:0] o);
  typedef struct packed { logic [63:0] x; logic [63:0] y; } q_t;
  typedef struct packed { q_t a; logic [3:0] t; } w_t;
  localparam w_t P = '{a: '{x: 64'('1), y: 64'(2)}, t: 4'd1};
  assign o = s ? P.a.x : P.a.y;
endmodule
