`timescale 1ns/1ps
program prg(output time t);
  assign t = 6ns;
endprogram
module dut(output time o);
  prg p(.t(o));
endmodule
