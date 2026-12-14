package ps;
  typedef struct packed { logic [7:0] a; } s_t;
  typedef s_t pa_t;
endpackage
module m #(parameter type T = logic) (input T d, output logic [7:0] o);
  assign o = d;
endmodule
module dut (input logic [7:0] x, output logic [7:0] o);
  typedef ps::s_t pa_t;
  m #(.T(ps::pa_t)) u0 (.d(x), .o(o));
endmodule
