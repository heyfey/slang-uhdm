`timescale 1ns/1ps
module dut(output logic [63:0] o);
  typedef time tt_t;
  parameter tt_t P = 5ns;
  assign o = P;
endmodule
