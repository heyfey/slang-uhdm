`timescale 1ns/1ps
package pk;
  parameter time P = 5ns;
endpackage
module dut(output logic [63:0] o);
  assign o = pk::P;
endmodule
