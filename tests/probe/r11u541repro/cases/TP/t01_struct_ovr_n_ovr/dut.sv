// rank 16: a def-view port `T [N-1:0]`, T defaults to logic and is overridden to a struct, N overridden.
module leaf #(parameter int unsigned N = 2, parameter type T = logic) (
  input T [N-1:0] i, output T o);
  assign o = i[0];
endmodule
module dut (input logic [11:0] i, output logic [3:0] o);
  typedef struct packed { logic [1:0] a; logic [1:0] b; } s_t;
  leaf #(.N(3), .T(s_t)) u (.i(i), .o(o));
endmodule
