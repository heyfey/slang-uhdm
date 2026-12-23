module sub #(parameter int W = 4, parameter type d_t = logic [W-1:0]) (input logic [W:0] x, output logic [W:0] y);
  typedef struct packed { d_t a; logic b; } s_t;
  s_t v;
  assign v = x;
  assign y = v;
endmodule
module dut (input logic [8:0] x, output logic [8:0] y, output logic [4:0] z);
  sub #(.W(8)) u1 (.x(x), .y(y));
  sub u2 (.x(x[4:0]), .y(z));
endmodule
