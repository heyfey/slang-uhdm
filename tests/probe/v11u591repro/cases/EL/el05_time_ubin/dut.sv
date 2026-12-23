`timescale 1ns/1ps
module dut(output logic o);
  class C;
    time a [2] = '{'b11, 'b10};
  endclass
  C c = new;
  assign o = 1'b0;
endmodule
