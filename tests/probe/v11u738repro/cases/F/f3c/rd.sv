`include "pk.sv"
module rd #(
  parameter pk::s_t     PC[2]  = pk::PR
) (output logic o);
  assign o = PC[0].l;
endmodule
