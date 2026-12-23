module top #(parameter int P = 0, parameter logic [3:0] Q = 4'h3) (input logic [3:0] x, output logic [3:0] o);
  assign o = (P != 0) ? x : Q;
endmodule
