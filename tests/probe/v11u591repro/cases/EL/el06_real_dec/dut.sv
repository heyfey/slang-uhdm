`timescale 1ns/1ps
module dut(output logic o);
  class C;
    real a [2] = '{4'd1, 4'd2};
  endclass
  C c = new;
  assign o = 1'b0;
endmodule
