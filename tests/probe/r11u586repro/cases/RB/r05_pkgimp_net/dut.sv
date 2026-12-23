package pk;
  parameter int unsigned W = 33;
endpackage
module dut import pk::*; (output logic [7:0] o);
  logic [W:0] x;
  assign x = '0;
  assign o = 8'(x);
endmodule
