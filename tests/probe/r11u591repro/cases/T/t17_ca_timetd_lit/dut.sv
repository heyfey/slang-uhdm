`timescale 1ns/1ps
module dut(output logic [63:0] o);
  typedef time tt_t;
  tt_t t;
  assign t = 2ns;
  assign o = t;
endmodule
