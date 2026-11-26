module top #(parameter int P = 0) (input logic x, output logic o);
  assign o = (P != 0) ? x : 1;
endmodule
