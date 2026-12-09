program prg #(parameter type T = logic) (input T i);
endprogram
module dut (input logic [3:0] i);
  typedef struct packed { logic [1:0] a; } n_t;
  typedef struct packed { n_t a; logic [1:0] b; } s_t;
  prg #(.T(s_t)) u (.i(i));
endmodule
