module dut(output wire [63:0] o);
  timeunit 1ps; timeprecision 1fs;
  wire time w = 9ns;
  assign o = w;
endmodule
