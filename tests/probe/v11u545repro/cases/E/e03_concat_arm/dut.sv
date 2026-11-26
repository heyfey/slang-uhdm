module top #(parameter int P = 0) (input logic [7:0] x, output logic [7:0] o);
  assign o = (P != 0) ? x : {4'h1, 4'h2};
endmodule
