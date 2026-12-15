`include "pk.sv"
`include "rd.sv"
module dut (output logic a);
  rd u (.o(a));
endmodule
