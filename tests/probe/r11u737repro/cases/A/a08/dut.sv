package p;
  typedef logic [3:0][7:0] f_t;
  typedef f_t [0:1] a_t;
endpackage
module dut (input logic [7:0] i, output logic [7:0] o);
  assign o = i;
endmodule
