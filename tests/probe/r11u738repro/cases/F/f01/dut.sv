`include "pk.sv"
module dut #(
  parameter pk::s_t     PC[2]  = pk::PR
) (output logic o);
  assign o = PC[0].l;
endmodule
