module top #(parameter int R = 3) (input logic [3:0] a, output logic [3:0] o);
  logic [3:0] m [0:R];
  assign m[0] = a;
  assign o = m[0];
endmodule
