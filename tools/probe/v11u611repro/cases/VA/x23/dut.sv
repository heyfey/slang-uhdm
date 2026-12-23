module dut #(parameter int W = 4) (input logic [W:0] x, output logic [W:0] y);
  localparam type d_t = logic [W-1:0];
  typedef struct packed { d_t a; logic b; } s_t;
  s_t v;
  assign v = x;
  assign y = v;
endmodule
