interface ifc #(parameter type T = logic) ();
  T x;
endinterface
module dut (input logic [3:0] i);
  typedef struct packed { logic [1:0] a; } n_t;
  typedef struct packed { logic [1:0] c; logic [1:0] b; } s_t;
  ifc #(.T(s_t)) u ();
  assign u.x = i;
endmodule
