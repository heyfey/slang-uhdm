module m #(parameter int W = 4, parameter type d_t = logic [W-1:0]) (input logic [W:0] x, output logic [W:0] y, output d_t q);
  typedef struct packed { d_t a; logic b; } s_t;
  s_t v;
  assign v = x;
  assign y = v;
  assign q = x[W:1];
endmodule
module dut (input logic [4:0] x, output logic [4:0] y, output logic [3:0] q);
  m u (.x, .y, .q);
endmodule
