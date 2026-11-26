module top #(parameter int P = 0) (input logic [1:0] x, output logic [3:0] o);
  assign o = (P != 0) ? {3'b0, x == 2'd1} : 4'b0;
endmodule
