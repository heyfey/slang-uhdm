module top #(parameter int P = 0, parameter logic [7:0] Q = 8'h9) (input logic [7:0] x, output logic [7:0] o);
  assign o = (P != 0) ? x : Q;
endmodule
