module top(output logic o);
  logic m [0:3];
  assign m = '{default: 1'b1};
  assign o = m[0];
endmodule
