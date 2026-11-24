// § tdChainBaseFirst525 (residue, tools/probe/r11u525repro/README.md)
module dut(input logic [31:0] a, output logic [31:0] o);
  typedef logic [7:0] z_t;
  typedef z_t [1:0] m_t;
  typedef m_t [1:0] a_t;
  a_t e;
  assign e = a;
  assign o = e;
endmodule
