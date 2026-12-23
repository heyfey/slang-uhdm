`timescale 1ns/1ps
class C;
  time t = 5ns;
endclass
module dut(output logic o);
  C c = new;
  assign o = 1'b0;
endmodule
