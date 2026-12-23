interface ichild #(parameter type T = logic) (input logic [5:0] i);
  T x;
  assign x = i;
endinterface
module dut (input logic [5:0] i);
  typedef struct packed { logic [3:0] a; } n_t;
  typedef struct packed { n_t a; logic [1:0] b; } s_t;
  ichild #(.T(s_t)) u (.i(i));
endmodule
