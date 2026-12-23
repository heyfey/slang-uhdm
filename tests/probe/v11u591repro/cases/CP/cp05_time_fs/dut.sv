`timescale 1ns/1fs
module dut(output logic o);
  class C;
    time t = 12fs;
  endclass
  C c = new;
  assign o = 1'b0;
endmodule
