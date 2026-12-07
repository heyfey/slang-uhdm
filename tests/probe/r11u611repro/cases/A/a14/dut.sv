module dut #(parameter int W = 4, parameter type d_t = logic [W-1:0]) (input logic [W:0] x, output logic [W:0] y);
  typedef struct { d_t a; logic b; } s_t;
  s_t v;
  assign v.a = x[W:1];
  assign v.b = x[0];
  assign y = {v.a, v.b};
endmodule
