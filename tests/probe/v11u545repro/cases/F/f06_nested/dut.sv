module top #(parameter int P = 1) (input logic [7:0] x, output logic [7:0] o);
  assign o = (P == 0) ? x + 8'd1 : (P == 1) ? 8'h2 : x - 8'd1;
endmodule
