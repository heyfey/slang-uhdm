`timescale 1ns/1ps
module dut(output logic o);
  localparam realtime P = 5ns;
  assign o = 1'b0;
endmodule
