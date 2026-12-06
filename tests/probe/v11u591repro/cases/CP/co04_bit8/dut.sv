`timescale 1ns/1ps
module dut(output logic o);
  class C;
    bit [7:0] t = 300ns - 1;
  endclass
  C c = new;
  assign o = 1'b0;
endmodule
