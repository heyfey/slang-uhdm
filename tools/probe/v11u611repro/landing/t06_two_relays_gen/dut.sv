module tap #(parameter type c_t = logic) (input c_t i, output c_t o);
  assign o = i;
endmodule
module mid #(parameter int W = 4, parameter type d_t = logic [W-1:0]) (input logic [W:0] x, output logic [W:0] y);
  typedef struct packed { d_t a; logic b; } s_t;
  s_t v, w;
  assign v = x;
  if (1) begin : g
    tap #(.c_t(s_t)) u (.i(v), .o(w));
    tap #(.c_t(s_t)) u2 (.i(w), .o(y));
  end
endmodule
module dut (input logic [4:0] x, output logic [4:0] y);
  mid u (.x(x), .y(y));
endmodule
