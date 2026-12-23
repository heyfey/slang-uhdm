package p;
  localparam int unsigned M = 4;
  typedef logic [0:M-1] f_t;
  typedef f_t [0:1] a_t;
endpackage
module dut (input logic [7:0] i, output logic [7:0] o);
  assign o = i;
endmodule
