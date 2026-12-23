`timescale 1ns/1ps
module sub(output time t);
  assign t = 5ns;
endmodule
module dut(output time t1, output time t2);
  sub u1(.t(t1));
  sub u2(.t(t2));
endmodule
