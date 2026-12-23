package q;
  typedef logic [3:0] a_t;
  typedef a_t b_t;
  typedef b_t c_t;
endpackage
module dut(input logic [3:0] a, output logic [3:0] y);
  q::c_t x;
  assign x = a;
  assign y = x;
endmodule
