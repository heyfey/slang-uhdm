`timescale 1ns/1ps
module dut(output logic o);
  class C;
    real a [2][2] = '{'{4'h1, 4'h2}, '{4'h3, 4'h4}};
  endclass
  C c = new;
  assign o = 1'b0;
endmodule
