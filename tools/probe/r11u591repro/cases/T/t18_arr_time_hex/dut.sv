`timescale 1ns/1ps
module dut(output logic [63:0] o);
  time a [2] = '{4'h1, 4'h2};
  assign o = a[0];
endmodule
