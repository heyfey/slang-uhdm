`timescale 1ns/1ps
module dut(output logic o);
  class C;
    bit t = 5ns > 2;
  endclass
  C c = new;
  assign o = 1'b0;
endmodule
