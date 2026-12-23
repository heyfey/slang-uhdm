module top(output logic [31:0] o);
  logic [31:0] m [0:3];
  assign m = '{default: 32'h0};
  assign o = m[0];
endmodule
