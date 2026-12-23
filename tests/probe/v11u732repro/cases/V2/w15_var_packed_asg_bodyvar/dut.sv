package ps;
  typedef struct packed { logic [7:0] a; } s_t;
  typedef struct packed { s_t in; logic [3:0] b; } n_t;
  typedef union packed { logic [7:0] w; s_t s; } u_t;
endpackage
module m #(parameter type T = logic)
  (input T [3:0] a_i, output logic [63:0] o);
  T [1:0] tv;
  T [1:0] tw;
  assign tv = a_i;
  assign tw = tv;
  assign o = 64'(a_i);
endmodule
module dut (input logic [63:0] x, output logic [63:0] o);
  typedef ps::s_t sa_tttt;
  m #(.T(sa_tttt)) u0 (.a_i(x[31:0]), .o(o));
endmodule
