package q;
  typedef logic [3:0] a_t;
  typedef a_t [1:0] b_t;
  typedef b_t c_t;
endpackage
import q::*;
module dut(input logic [7:0] a, output logic [7:0] y);
  c_t x;
  assign x = a;
  assign y = x;
endmodule
