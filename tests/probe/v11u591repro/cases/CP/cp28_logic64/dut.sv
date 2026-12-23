`timescale 1ns/1ps
module dut(output logic o);
  class C;
    logic [63:0] t = 9200s;
  endclass
  C c = new;
  assign o = 1'b0;
endmodule
