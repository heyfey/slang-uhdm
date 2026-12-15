`include "pk.sv"
module rd #(
  parameter pk::s_t     PC[2]  = pk::PR
) (output logic o);
  assign o = PC[0].l;
endmodule
module dut (output logic a, output logic b);
  rd u (.o(a));
  rd #(.PC(pk::PR)) v (.o(b));
endmodule
