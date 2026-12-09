package pk;
  parameter int unsigned A = 4;
endpackage
module dut #(parameter int unsigned B = 8, parameter int unsigned W = $clog2(B / pk::A)) (output logic [31:0] o);
  assign o = W;
endmodule
