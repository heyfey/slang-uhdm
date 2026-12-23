`timescale 1ns/1ps
module dut(output logic o);
  typedef time tt_t;
  class C;
    tt_t t = 5ns;
  endclass
  C c = new;
  assign o = 1'b0;
endmodule
