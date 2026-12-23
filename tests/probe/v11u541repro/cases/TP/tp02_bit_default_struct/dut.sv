module leaf #(parameter int N = 2, parameter type T = bit) (input T [N-1:0] i, output T o);
  assign o = i[1];
endmodule
module dut (input logic [7:0] i, output logic [3:0] o);
  typedef struct packed { logic [1:0] a; logic [1:0] b; } s_t;
  leaf #(.T(s_t)) u (.i(i), .o(o));
endmodule
