module leaf #(parameter type T = logic) (input T i, output logic [3:0] o);
  assign o = i;
endmodule
module dut (input logic [3:0] i, output logic [3:0] o);
  typedef struct packed { logic [1:0] a; } n_t;
  typedef logic [1:0] w_t;
  typedef struct packed { n_t a; w_t b; } s_t;
  leaf #(.T(s_t)) u (.i(i), .o(o));
endmodule
