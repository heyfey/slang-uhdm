`timescale 1ns/1ps
module dut(output logic o);
  class C;
    time a [2] = '{4'sh1, -4'h2};
  endclass
  C c = new;
  assign o = 1'b0;
endmodule
