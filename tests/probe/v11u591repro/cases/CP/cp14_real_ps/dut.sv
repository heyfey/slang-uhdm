`timescale 1ns/1ps
module dut(output logic o);
  class C;
    real t = 250ps;
  endclass
  C c = new;
  assign o = 1'b0;
endmodule
