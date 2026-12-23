module leaf #(parameter int N = 2, parameter type T = logic signed [1:0]) (input T [N-1:0] i, output T o);
  assign o = i[0];
endmodule
module dut (input logic [5:0] i, output logic [2:0] o);
  typedef enum logic [2:0] { A, B, C } e_t;
  leaf #(.N(2), .T(e_t)) u (.i(i), .o(o));
endmodule
