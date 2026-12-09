package pk;
  parameter int unsigned A = 4;
endpackage
module dut #(parameter int unsigned B = 8) (output logic [31:0] o);
  localparam int unsigned W = (B == 4) ? pk::A : 2;
  assign o = W;
endmodule
