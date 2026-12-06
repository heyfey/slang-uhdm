`timescale 1ns/1ps
module child(output time t);
  assign t = 2ns;
endmodule
module dut(output time a, output time b);
  child u1(.t(a));
  child u2(.t(b));
endmodule
