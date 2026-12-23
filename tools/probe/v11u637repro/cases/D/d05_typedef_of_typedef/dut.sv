module leaf #(parameter type T = logic) (input T i, output logic [3:0] o);
  assign o = i;
endmodule
module dut (input logic [3:0] i, output logic [3:0] o);
  typedef struct packed { logic [1:0] a; } n_t;
  typedef struct packed { n_t a; logic [1:0] b; } s_t;
  typedef s_t s2_t;
  leaf #(.T(s2_t)) u (.i(i), .o(o));
endmodule
