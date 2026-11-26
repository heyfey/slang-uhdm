module leaf #(parameter int N = 2, parameter type T = logic) (input T [1:0][N-1:0] i, output T o);
  assign o = i[1][0];
endmodule
module dut (input logic [15:0] i, output logic [3:0] o);
  typedef struct packed { logic [1:0] a; logic [1:0] b; } s_t;
  leaf #(.N(2), .T(s_t)) u (.i(i), .o(o));
endmodule
