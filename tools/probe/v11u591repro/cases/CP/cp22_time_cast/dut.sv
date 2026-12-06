`timescale 1ns/1ps
module dut(output logic o);
  class C;
    time t = time'(5ns);
  endclass
  C c = new;
  assign o = 1'b0;
endmodule
