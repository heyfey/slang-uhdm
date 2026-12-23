`timescale 1ns/1ps
package pk;
  class C;
    time t = 5ns;
    realtime r = 7us;
  endclass
endpackage
module dut(output logic o);
  pk::C c = new;
  assign o = 1'b0;
endmodule
