module leaf #(parameter int N = 2, parameter type T = logic) (input logic [15:0] x, output T o);
  T [N-1:0] w;
  assign w = x;
  assign o = w[0];
endmodule
module dut (input logic [15:0] i, output logic [3:0] o);
  typedef struct packed { logic [1:0] a; logic [1:0] b; } s_t;
  leaf #(.N(2), .T(s_t)) u (.x(i), .o(o));
endmodule
