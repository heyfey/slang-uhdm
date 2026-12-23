// rank 16: the dimensioned type-parameter port is an OUTPUT.
module leaf #(parameter int unsigned N = 2, parameter type T = logic) (
  input T i, output T [N-1:0] o);
  assign o = {N{i}};
endmodule
module dut (input logic [3:0] i, output logic [11:0] o);
  typedef struct packed { logic [1:0] a; logic [1:0] b; } s_t;
  leaf #(.N(3), .T(s_t)) u (.i(i), .o(o));
endmodule
