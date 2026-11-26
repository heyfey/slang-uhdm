module top #(parameter int P = 0) (input logic [1:0] x, output logic [1:0] o);
  assign o = (P != 0) ? x : 2'b01;
endmodule
