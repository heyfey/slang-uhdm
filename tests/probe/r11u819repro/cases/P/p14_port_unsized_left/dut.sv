module top #(parameter int N = 2) (input logic [1<<N:0] x, output logic o);
  assign o = x[0];
endmodule
