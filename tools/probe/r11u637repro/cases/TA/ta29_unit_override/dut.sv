typedef struct packed { logic [1:0] a; } n_t;
typedef struct packed { n_t a; logic [1:0] b; } s_t;
module leaf #(parameter type T = s_t) (input T i, output logic [3:0] o);
  assign o = i;
endmodule
module dut (input logic [3:0] i, output logic [3:0] o);
  leaf #(.T(s_t)) u (.i(i), .o(o));
endmodule
