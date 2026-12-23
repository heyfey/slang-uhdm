module top #(parameter int P = 0) (input logic [7:0] x, output logic [3:0] a, output logic [3:0] b);
  assign {a, b} = (P != 0) ? x + 8'd1 : 8'h96;
endmodule
