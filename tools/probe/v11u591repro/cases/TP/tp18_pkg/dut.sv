`timescale 1ns/1ps
package pk;
  parameter time P = 4'h5;
endpackage
module dut(output logic [63:0] o);
  assign o = pk::P;
endmodule
