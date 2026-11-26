module top #(parameter int P = 1) (input logic [7:0] x, output logic [7:0] o);
  assign o = (P != 0) ? 8'h3C : x + 8'd1;
endmodule
