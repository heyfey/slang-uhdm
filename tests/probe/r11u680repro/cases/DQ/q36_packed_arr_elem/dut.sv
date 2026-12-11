module top(output logic [7:0] o);
  logic [1:0][3:0] m [0:3];
  assign m = '{default: 0};
  assign o = m[0];
endmodule
