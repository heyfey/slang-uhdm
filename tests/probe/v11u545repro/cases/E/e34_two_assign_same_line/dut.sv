module top #(parameter int P = 0) (input logic [7:0] x, output logic [7:0] o, output logic [7:0] p);
  assign o = (P != 0) ? x : 8'h1, p = (P == 0) ? 8'h2 : x;
endmodule
