module leaf #(parameter int N = 2, parameter type T = logic) (input T [N-1:0] i, output T o);
  assign o = i[0];
endmodule
module dut (input logic [7:0] i, output logic [3:0] o);
  typedef union packed { logic [3:0] a; logic [3:0] b; } u_t;
  leaf #(.N(2), .T(u_t)) u (.i(i), .o(o));
endmodule
