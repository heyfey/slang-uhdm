module top #(
  localparam int L = 3
)(
  input  logic [L:0] a_i,
  output logic [L:0] b_o
);
  assign b_o = a_i;
endmodule
