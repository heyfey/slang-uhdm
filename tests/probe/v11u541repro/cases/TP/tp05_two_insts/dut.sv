module leaf #(parameter int N = 2, parameter type T = logic) (input T [N-1:0] i, output T o);
  assign o = i[0];
endmodule
module dut (input logic [7:0] i, output logic [3:0] o, output logic o1);
  typedef struct packed { logic [1:0] a; logic [1:0] b; } s_t;
  leaf #(.N(2), .T(s_t)) u (.i(i), .o(o));
  leaf #(.N(3)) u1 (.i(i[2:0]), .o(o1));
endmodule
