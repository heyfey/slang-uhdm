package q;
  typedef logic [3:0] a_t;
endpackage
module dut(input logic [7:0] a, output logic [7:0] y);
  typedef q::a_t [1:0] b_t;
  typedef b_t c_t;
  c_t x;
  assign x = a;
  assign y = x;
endmodule
