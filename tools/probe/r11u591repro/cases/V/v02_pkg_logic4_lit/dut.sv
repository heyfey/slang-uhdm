`timescale 1ns/1ps
package pk;
  logic [3:0] t = 20ns;
endpackage
module dut(output logic [63:0] o);
  assign o = pk::t;
endmodule
