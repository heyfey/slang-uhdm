`timescale 1ns/1ps
module dut(output logic [63:0] o);
  parameter int P = 5ns;
  assign o = P;
endmodule
