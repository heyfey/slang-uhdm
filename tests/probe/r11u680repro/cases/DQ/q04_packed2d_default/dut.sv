module top(output logic [31:0] o);
  logic [3:0][31:0] m;
  assign m = '{default: 32'h5};
  assign o = m[0];
endmodule
