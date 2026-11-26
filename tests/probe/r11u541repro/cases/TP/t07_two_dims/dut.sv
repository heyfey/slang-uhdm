// rank 16: two packed dims on the type parameter, struct override, N overridden.
module leaf #(parameter int unsigned N = 2, parameter type T = logic) (
  input T [1:0][N-1:0] i, output T o);
  assign o = i[0][0];
endmodule
module dut (input logic [23:0] i, output logic [3:0] o);
  typedef struct packed { logic [1:0] a; logic [1:0] b; } s_t;
  leaf #(.N(3), .T(s_t)) u (.i(i), .o(o));
endmodule
