module leaf #(parameter type T = logic) (input T i, output logic [7:0] o);
  assign o = i;
endmodule
module dut (input logic [7:0] i, output logic [7:0] o);
  typedef struct packed { logic [1:0] a; } n_t;
  typedef struct packed { n_t a; logic [1:0] b; } s_t;
  leaf #(.T(s_t [1:0])) u (.i(i), .o(o));
endmodule
