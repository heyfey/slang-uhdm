package pk;
  parameter int unsigned W = 33;
endpackage
module dut import pk::*; #(parameter logic [W:0] P [2] = '{0, 0}) (output logic [7:0] o);
  assign o = 8'(P[0]);
endmodule
