`timescale 1ns/1ps
module sub(output logic [63:0] t);
  assign t = 7ns;
endmodule
module dut(output logic [63:0] t);
  sub u(.t);
endmodule
