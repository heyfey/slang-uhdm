module top #(parameter int P = 0) (input logic [39:0] x, output logic [39:0] o);
  assign o = (P != 0) ? x + 40'd1 : 4294967297;
endmodule
