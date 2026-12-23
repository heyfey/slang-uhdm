module top #(parameter int P = 0, parameter logic [7:0] Q = 8'h3c) (input logic [7:0] x, output logic [7:0] o);
  assign o = (P != 0) ? x + 8'd1 : Q;
endmodule
