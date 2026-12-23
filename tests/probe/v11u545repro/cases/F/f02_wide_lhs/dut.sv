module top #(parameter int P = 0) (input logic [15:0] x, output logic [15:0] o);
  assign o = (P != 0) ? x + 16'd1 : 4'hF;
endmodule
