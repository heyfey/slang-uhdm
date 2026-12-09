package pk;
  parameter int unsigned A = 4;
endpackage
module dut #(parameter int unsigned B = 8) (output logic [31:0] o);
  localparam int unsigned W = $unsigned(B / pk::A);
  assign o = W;
endmodule
