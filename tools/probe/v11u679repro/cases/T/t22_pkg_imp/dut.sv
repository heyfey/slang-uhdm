package p;
  typedef logic [7:0] w_t;
  typedef w_t [1:0] e_t;
endpackage
module dut #(parameter type T = logic [7:0], parameter N = 2)(output logic [31:0] o);
  import p::*;
  e_t s;
endmodule
