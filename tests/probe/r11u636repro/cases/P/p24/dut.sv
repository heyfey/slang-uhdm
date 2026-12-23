package pk;
  parameter int unsigned A = 4;
endpackage
module dut import pk::*; #(parameter int unsigned B = 8) (output logic [31:0] o);
  localparam int unsigned W = $clog2(B / A);
  assign o = W;
endmodule
