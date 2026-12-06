`timescale 1ns/1ps
module dut(output logic o);
  class C;
    real q [$] = '{4'h1, 4'h2};
  endclass
  C c = new;
  assign o = 1'b0;
endmodule
