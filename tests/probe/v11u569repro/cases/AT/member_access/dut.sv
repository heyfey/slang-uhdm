module dut #(parameter int W = 8) (input logic [31:0] i, output logic [31:0] o);
  typedef logic [W-1:0] t_t;
  typedef struct packed { t_t a; t_t b; } s_t;
  s_t x;
  assign x.a = i[W-1:0];
  assign x.b = ~x.a;
  assign o = {x.b, x.a};
endmodule
