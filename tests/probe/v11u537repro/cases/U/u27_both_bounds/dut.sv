module top #(parameter int R = 3, parameter int L = 1) (input logic [3:0] a, output logic [3:0] o);
  logic [3:0] m [R:L];
  assign m[1] = a;
  assign o = m[1];
endmodule
