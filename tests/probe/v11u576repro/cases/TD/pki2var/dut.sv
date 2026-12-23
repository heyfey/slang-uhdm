package tk;
  typedef logic [7:0] e_t;
endpackage
module dut import tk::*; (input logic [31:0] a, output logic [31:0] o);
  e_t [1:0][1:0] v;
  assign v = a;
  assign o = v;
endmodule
