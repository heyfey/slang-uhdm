module sub #(parameter int W = 4, parameter type d_t = logic [W-1:0]) (input logic [8:0] x, output logic [8:0] y);
  typedef struct packed { d_t a; logic b; } s_t;
  d_t q;
  s_t v;
  assign v = x;
  assign q = v.a;
  assign y = {q, v.b};
endmodule
module dut (input logic [8:0] x, output logic [8:0] y);
  sub #(.d_t(logic [7:0])) u1 (.x(x), .y(y));
endmodule
