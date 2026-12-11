module top #(parameter logic [31:0] P = 32'h5) (output logic [31:0] o);
  logic [31:0] m [0:3];
  assign m = '{default: P};
  assign o = m[0];
endmodule
