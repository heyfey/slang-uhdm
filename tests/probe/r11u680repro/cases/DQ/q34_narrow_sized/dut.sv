module top(output logic [3:0] o);
  logic [3:0] m [0:3];
  assign m = '{default: 8'h5};
  assign o = m[0];
endmodule
