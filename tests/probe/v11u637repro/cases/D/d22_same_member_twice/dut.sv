module leaf #(parameter type T = logic) (input T i, output logic [3:0] o);
  assign o = i[3:0];
endmodule
module dut (input logic [3:0] i, output logic [3:0] o);
  typedef struct packed { logic [1:0] a; } n_t;
  typedef struct packed { n_t a; n_t b; } s_t;
  leaf #(.T(s_t)) u (.i(i), .o(o));
endmodule
