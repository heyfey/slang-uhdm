module top(output logic [7:0] o);
  logic [7:0] m [2][2];
  assign m = '{default: 0};
  assign o = m[0][0];
endmodule
