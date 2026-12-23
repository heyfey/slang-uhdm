package p;
  typedef enum logic [3:0] { On = 4'h5, Off = 4'ha } e_t;
  typedef e_t f_t;
  parameter f_t Pe = On;
endpackage
module dut import p::*; (input logic [3:0] x, output logic a);
  always_comb a = (x == Pe);
endmodule
