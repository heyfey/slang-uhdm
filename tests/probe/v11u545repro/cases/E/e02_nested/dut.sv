module top #(parameter int P = 1) (input logic [7:0] x, output logic [7:0] o);
  assign o = (P == 0) ? x : (P == 1) ? 8'h2 : 8'h3;
endmodule
