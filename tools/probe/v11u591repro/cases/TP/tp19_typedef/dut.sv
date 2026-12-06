`timescale 1ns/1ps
module dut(output logic [63:0] o);
  typedef time t_t;
  parameter t_t P = 4'h5;
  assign o = P;
endmodule
