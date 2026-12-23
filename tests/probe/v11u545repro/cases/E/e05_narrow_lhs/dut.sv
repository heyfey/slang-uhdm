module top #(parameter int P = 0) (input logic [3:0] x, output logic [3:0] o);
  assign o = (P != 0) ? x : 8'hA5;
endmodule
