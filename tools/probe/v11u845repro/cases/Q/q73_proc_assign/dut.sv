module top(output logic o);
  logic [7:0] v [4];
  initial v = '{default: 1};
  assign o = v[0][0];
endmodule
