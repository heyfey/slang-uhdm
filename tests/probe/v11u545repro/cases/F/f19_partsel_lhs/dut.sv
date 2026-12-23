module top #(parameter int P = 0) (input logic [3:0] x, output logic [7:0] o);
  assign o[3:0] = (P != 0) ? x + 4'd1 : 4'h1;
  assign o[7:4] = 4'h0;
endmodule
