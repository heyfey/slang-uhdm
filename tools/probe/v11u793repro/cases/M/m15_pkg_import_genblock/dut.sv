package pk;
  localparam F = 5;
endpackage
import pk::*;
module dut;
  if (1) begin : g
    logic [3:0] r [F];
  end
endmodule
