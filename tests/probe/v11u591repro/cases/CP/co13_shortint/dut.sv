`timescale 1ns/1ps
module dut(output logic o);
  class C;
    shortint t = 70000ns + 0;
  endclass
  C c = new;
  assign o = 1'b0;
endmodule
