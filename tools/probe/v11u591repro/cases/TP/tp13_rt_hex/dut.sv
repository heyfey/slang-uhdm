`timescale 1ns/1ps
module dut(output logic [63:0] o);
  parameter realtime P = 4'h5;
  assign o = P;
endmodule
