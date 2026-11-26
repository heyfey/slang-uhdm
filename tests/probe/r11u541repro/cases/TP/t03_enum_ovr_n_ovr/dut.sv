// rank 16: as t01, T overridden to an enum.
module leaf #(parameter int unsigned N = 2, parameter type T = logic) (
  input T [N-1:0] i, output T o);
  assign o = i[0];
endmodule
module dut (input logic [5:0] i, output logic [1:0] o);
  typedef enum logic [1:0] { A, B, C } e_t;
  leaf #(.N(3), .T(e_t)) u (.i(i), .o(o));
endmodule
