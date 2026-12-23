`timescale 1ns/1ps
module dut(output logic o);
  class C;
    time t = 5ns << 1;
  endclass
  C c = new;
  assign o = 1'b0;
endmodule
