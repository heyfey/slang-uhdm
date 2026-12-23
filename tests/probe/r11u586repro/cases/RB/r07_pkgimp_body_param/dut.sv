package pk;
  parameter int unsigned W = 33;
endpackage
module dut import pk::*; (output logic [7:0] o);
  localparam logic [W:0] P = 0;
  assign o = 8'(P);
endmodule
