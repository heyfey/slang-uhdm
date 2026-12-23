`timescale 1ns/1ps
module dut(output logic o);
  typedef realtime rt_t;
  rt_t t;
  assign t = 2ns;
  assign o = 1'b0;
endmodule
