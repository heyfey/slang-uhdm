module leaf #(parameter type T = logic) (input T i, output T o);
  assign o = i;
endmodule
module dut (input logic [3:0] i, output logic [3:0] o);
  typedef struct packed { logic [1:0] a; logic [1:0] b; } n_t;
  typedef union packed { n_t a; logic [3:0] b; } s_t;
  leaf #(.T(s_t)) u (.i(i), .o(o));
endmodule
