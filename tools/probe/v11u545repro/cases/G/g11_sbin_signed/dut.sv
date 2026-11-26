module top #(parameter int P = 0) (input logic [7:0] x, output logic signed [7:0] o);
  assign o = (P != 0) ? x + 8'd1 : 4'sb1001;
endmodule
