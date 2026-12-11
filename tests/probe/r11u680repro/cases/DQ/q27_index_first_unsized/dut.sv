module top(output logic [31:0] o);
  logic [31:0] m [0:3];
  assign m = '{0: 1, default: 0};
  assign o = m[0];
endmodule
