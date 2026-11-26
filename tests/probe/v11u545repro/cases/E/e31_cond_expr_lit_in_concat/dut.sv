module top #(parameter int P = 0) (input logic [3:0] x, output logic [7:0] o);
  assign o = {x, (P != 0) ? x : 4'h3};
endmodule
