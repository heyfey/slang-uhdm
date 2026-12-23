module leaf #(parameter type T = logic, parameter type U = logic) (input logic [3:0] i);
  T x;
  U y;
  assign y = i;
endmodule
module dut (input logic [3:0] i);
  typedef struct packed { logic [1:0] a; } n_t;
  typedef struct packed { n_t a; logic [1:0] b; } s_t;
  typedef struct packed { n_t a; logic [1:0] c; } r_t;
  leaf #(.T(s_t), .U(r_t)) u (.i(i));
endmodule
