`timescale 1ns/1ps
module dut(output logic o);
  class C;
    byte t = 2 * 300ns;
  endclass
  C c = new;
  assign o = 1'b0;
endmodule
