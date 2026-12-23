module leaf #(parameter int N = 2, parameter type T = logic) (input T [N-1:0] i [2], output T o);
  assign o = i[1][0];
endmodule
module dut (input logic [7:0] a, input logic [7:0] b, output logic [3:0] o);
  typedef struct packed { logic [1:0] a; logic [1:0] b; } s_t;
  s_t [1:0] w [2];
  assign w[0] = a;
  assign w[1] = b;
  leaf #(.N(2), .T(s_t)) u (.i(w), .o(o));
endmodule
