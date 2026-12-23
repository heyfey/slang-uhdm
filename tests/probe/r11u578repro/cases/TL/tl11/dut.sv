`timescale 1ns/1ps
module sub(output logic [63:0] t);
  assign t = 6ns;
endmodule
module dut(output logic [63:0] t1, output logic [63:0] t2);
  sub u1(.t(t1));
  sub u2(.t(t2));
endmodule
