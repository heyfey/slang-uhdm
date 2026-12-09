module leaf #(parameter type T = logic) (input T i, output logic [3:0] o);
  assign o = i;
endmodule
module dut (input logic [3:0] i, output logic [3:0] o);
  typedef struct packed { logic [1:0] a; } n_t;
  typedef struct packed { n_t a; logic [1:0] b; } s_t;
  typedef struct packed { logic [1:0] b; n_t a; } r_t;
  logic [3:0] o2;
  leaf #(.T(s_t)) u (.i(i), .o(o));
  leaf #(.T(r_t)) w (.i(i), .o(o2));
endmodule
