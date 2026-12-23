`timescale 1ns/1ps
package pk;
  longint t = 5ns;
endpackage
module dut(output logic [63:0] o);
  assign o = pk::t;
endmodule
