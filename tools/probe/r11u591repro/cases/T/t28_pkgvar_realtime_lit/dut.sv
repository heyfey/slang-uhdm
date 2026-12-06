`timescale 1ns/1ps
package pk;
  realtime t = 5ns;
endpackage
module dut(output logic [63:0] o);
  assign o = 0;
endmodule
