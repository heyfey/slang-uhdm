module top #(parameter int P = 1) (input logic [3:0] x, output logic [3:0] o);
  assign o = (P != 0) ? 4'h5 : x;
endmodule
