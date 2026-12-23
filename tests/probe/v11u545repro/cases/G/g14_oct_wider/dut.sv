module top #(parameter int P = 0) (input logic [7:0] x, output logic [15:0] o);
  assign o = (P != 0) ? x + 8'd1 : 6'o77;
endmodule
