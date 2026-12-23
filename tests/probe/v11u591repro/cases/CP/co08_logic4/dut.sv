`timescale 1ns/1ps
module dut(output logic o);
  class C;
    logic [3:0] t = 1 + 17ns;
  endclass
  C c = new;
  assign o = 1'b0;
endmodule
