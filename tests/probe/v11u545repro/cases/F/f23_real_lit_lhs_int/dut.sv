module top #(parameter int P = 0) (input logic [7:0] x, output logic [7:0] o, output logic [7:0] p);
  assign o = (P != 0) ? x + 8'd1 : 8'd3;
  assign p = (P == 0) ? x - 8'd1 : 8'd4;
endmodule
