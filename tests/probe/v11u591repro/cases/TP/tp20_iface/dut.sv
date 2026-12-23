`timescale 1ns/1ps
interface ifc;
  parameter time P = 4'h5;
endinterface
module dut(output logic [63:0] o);
  ifc i();
  assign o = i.P;
endmodule
