package p;
  typedef logic [0:3][7:0] f_t;
  typedef f_t [0:1] a_t;
endpackage
module dut (input p::a_t i, output logic [7:0] o);
  assign o = i[0][1];
endmodule
