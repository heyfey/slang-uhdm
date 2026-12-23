module top #(parameter int P = 0) (input logic signed [7:0] x, output logic signed [7:0] o);
  assign o = (P != 0) ? x + 8'sd1 : 8'sd5;
endmodule
