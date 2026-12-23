`timescale 1ns/1ps
module dut(output time t);
  assign t = 1 ? 2ns : 3ns;
endmodule
