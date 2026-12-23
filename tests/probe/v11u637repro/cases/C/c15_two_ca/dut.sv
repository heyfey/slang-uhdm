module leaf #(parameter type T = logic) (input logic [3:0] i);
  T x;
  T y;
  assign x = i;
  assign y = i;
endmodule
module dut (input logic [3:0] i);
  typedef struct packed { logic [1:0] a; } n_t;
  typedef struct packed { n_t a; logic [1:0] b; } s_t;
  leaf #(.T(s_t)) u (.i(i));
endmodule
