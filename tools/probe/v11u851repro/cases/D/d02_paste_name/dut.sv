`define MK(n, v) \
  `define n``_W v
module top(output logic [7:0] x);
`MK(A, 8)
  assign x = `A_W;
endmodule
