module top(output logic [31:0] o);
  logic [31:0] m [0:3];
  assign m = '{0: 32'h1, default: 32'h5};
  assign o = m[0];
endmodule
