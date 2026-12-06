`timescale 1ps/1fs
module dut(output logic o);
  class C;
    realtime t = 3.5ns;
  endclass
  C c = new;
  assign o = 1'b0;
endmodule
