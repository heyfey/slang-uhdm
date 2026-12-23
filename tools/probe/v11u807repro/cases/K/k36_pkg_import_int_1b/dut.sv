package pk;
  parameter int P = 1'b1;
endpackage
module dut import pk::*; (output logic [7:0] o);
  assign o = P + 1'b1;
endmodule
