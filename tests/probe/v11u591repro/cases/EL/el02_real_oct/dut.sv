`timescale 1ns/1ps
module dut(output logic o);
  class C;
    real a [2] = '{4'o1, 4'o2};
  endclass
  C c = new;
  assign o = 1'b0;
endmodule
