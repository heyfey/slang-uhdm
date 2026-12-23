module leaf #(parameter type T = logic) (input T i, output T o);
  assign o = i;
endmodule
module dut (input logic [5:0] i, output logic [5:0] o);
  typedef struct packed { logic [1:0] a; } n_t;
  typedef struct packed { n_t [1:0] a; logic [1:0] b; } s_t;
  leaf #(.T(s_t)) u (.i(i), .o(o));
endmodule
