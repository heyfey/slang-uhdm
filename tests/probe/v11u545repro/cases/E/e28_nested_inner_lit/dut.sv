module top #(parameter int P = 2) (input logic [7:0] x, output logic [7:0] o);
  assign o = (P == 0) ? x : ((P == 1) ? x + 8'd1 : 8'b1010_0101);
endmodule
