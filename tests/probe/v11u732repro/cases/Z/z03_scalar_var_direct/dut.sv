package ps;
  typedef struct packed { logic [7:0] a; } s_t;
endpackage
module m #(parameter type T = logic) (input T d, output logic [7:0] o);
  T tv;
  assign tv = d;
  assign o = tv;
endmodule
module dut (input logic [7:0] x, output logic [7:0] o);
  typedef ps::s_t sa_t;
  m #(.T(ps::s_t)) u0 (.d(x), .o(o));
endmodule
