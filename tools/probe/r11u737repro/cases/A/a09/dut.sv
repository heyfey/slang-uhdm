module dut (input logic [7:0] i, output logic [7:0] o);
  typedef logic [0:3][7:0] f_t;
  typedef f_t [0:1] a_t;
  assign o = i;
endmodule
