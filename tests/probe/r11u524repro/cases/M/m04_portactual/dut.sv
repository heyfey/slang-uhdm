module leaf #(parameter int W = 1) (input logic [W-1:0] d_i, output logic [W-1:0] d_o);
  assign d_o = d_i;
endmodule
module inner #(parameter type T = logic) (input logic [7:0] a, input T m, output logic [7:0] q);
  typedef struct packed { logic [7:0] dp; T ar; } s_t;
  s_t r;
  assign r.dp = a;
  assign r.ar = m;
  leaf #(.W(8)) u (.d_i(r.dp), .d_o(q));
endmodule
module dut(input logic [7:0] a, input logic [10:0] m, output logic [7:0] q);
  inner #(.T(logic [10:0])) i1 (.a(a), .m(m), .q(q));
endmodule
