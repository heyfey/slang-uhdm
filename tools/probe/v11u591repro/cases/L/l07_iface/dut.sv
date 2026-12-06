`timescale 1ns/1ps
interface ifc;
  time t;
  assign t = 6ns;
endinterface
module dut(output logic [63:0] o);
  ifc i();
  assign o = i.t;
endmodule
