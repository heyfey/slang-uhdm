module top #(parameter N = 2) (input logic [7:0] c, output logic [3:0] e);
  assign e = {N{c}}[11:8];
endmodule
