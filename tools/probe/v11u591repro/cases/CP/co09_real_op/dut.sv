`timescale 1ns/1ps
module dut(output logic o);
  class C;
    real t = 2 * 5ns;
  endclass
  C c = new;
  assign o = 1'b0;
endmodule
