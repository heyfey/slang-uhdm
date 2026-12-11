module top(input logic c, output logic [31:0] o);
  logic [31:0] m [0:3];
  assign m = c ? '{default: 32'h5} : '{default: 32'h6};
  assign o = m[0];
endmodule
