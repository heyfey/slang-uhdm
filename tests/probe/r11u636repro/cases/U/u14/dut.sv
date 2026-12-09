package pk;
  parameter int unsigned P = 5;
endpackage
import pk::*;
module dut(output logic [25:0] o);
  assign o = P;
endmodule
