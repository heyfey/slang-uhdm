// rank 16: the relayed form of the rows (`.N(N), .T(T)` from a parent that got a struct).
module leaf #(parameter int unsigned N = 2, parameter type T = logic) (
  input T [N-1:0] i, output T o);
  assign o = i[0];
endmodule
module mid #(parameter int unsigned N = 2, parameter type T = logic) (
  input T [N-1:0] i, output T o);
  leaf #(.N(N), .T(T)) u (.i(i), .o(o));
endmodule
module dut (input logic [7:0] i, output logic [3:0] o);
  typedef struct packed { logic [1:0] a; logic [1:0] b; } s_t;
  mid #(.T(s_t)) u (.i(i), .o(o));
endmodule
