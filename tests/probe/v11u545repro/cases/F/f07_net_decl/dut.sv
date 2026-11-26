module top #(parameter int P = 0) (input logic [7:0] x, output logic [7:0] o);
  wire [7:0] w = (P != 0) ? x + 8'd1 : 8'h3;
  assign o = w;
endmodule
