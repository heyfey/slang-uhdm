module top #(parameter int P = 0) (input logic [1:0] x, output logic o);
  assign o = (P != 0) ? (x == 2'd1) : 1'b0;
endmodule
