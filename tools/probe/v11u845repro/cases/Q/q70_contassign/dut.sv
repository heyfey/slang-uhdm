module top(output logic o);
  logic [7:0] w [4];
  assign w = '{default: 1};
  assign o = w[0][0];
endmodule
