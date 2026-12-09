module chld #(parameter int W = 32) (input logic s, output logic [63:0] o);
  typedef struct packed { logic [63:0] x; logic [63:0] y; } q_t;
  localparam q_t P = '{x: W'(1), y: W'(2)};
  assign o = s ? P.x : P.y;
endmodule
module dut (input logic s, output logic [63:0] o);
  chld #(.W(64)) u (.s(s), .o(o));
endmodule
