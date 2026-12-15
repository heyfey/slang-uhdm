package p;
  typedef logic [7:0] f_t;
  typedef f_t [0:1] a_t;
endpackage
module dut import p::*; (input a_t j, output logic [7:0] o);
  assign o = j[1];
endmodule
