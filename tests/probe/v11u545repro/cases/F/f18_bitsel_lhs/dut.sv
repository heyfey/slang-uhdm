module top #(parameter int P = 0) (input logic [1:0] x, output logic [1:0] o);
  assign o[0] = (P != 0) ? x[0] & x[1] : 1'b1;
  assign o[1] = x[1];
endmodule
