// rank 16 control: as t01, N NOT overridden.
module leaf #(parameter int unsigned N = 2, parameter type T = logic) (
  input T [N-1:0] i, output T o);
  assign o = i[0];
endmodule
module dut (input logic [7:0] i, output logic [3:0] o);
  typedef struct packed { logic [1:0] a; logic [1:0] b; } s_t;
  leaf #(.T(s_t)) u (.i(i), .o(o));
endmodule
