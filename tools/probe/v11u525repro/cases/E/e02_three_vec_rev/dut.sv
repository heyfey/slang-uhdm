module dut(input logic [3:0] a, output logic [3:0] y);
  typedef logic [3:0] z_t;
  typedef z_t m_t;
  typedef m_t a_t;
  a_t x;
  assign x = a;
  assign y = x;
endmodule
