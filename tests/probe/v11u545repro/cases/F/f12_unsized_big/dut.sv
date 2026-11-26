module top #(parameter int P = 0) (input logic [3:0] x, output logic [3:0] o);
  assign o = (P != 0) ? x + 4'd1 : 100;
endmodule
