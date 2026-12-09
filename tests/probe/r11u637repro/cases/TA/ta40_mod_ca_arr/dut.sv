module ichild #(parameter type T = logic) (input logic [11:0] i);
  T [1:0] x;
  assign x = i;
endmodule
module dut (input logic [11:0] i);
  typedef struct packed { logic [3:0] a; } n_t;
  typedef struct packed { n_t a; logic [1:0] b; } s_t;
  ichild #(.T(s_t)) u (.i(i));
endmodule
