module top #(parameter int P = 0) (input logic [1:0] x, output logic o);
  assign o = (P == 1) ? x[0] : (P == 0) ? 1'b1 : x[1];
endmodule
