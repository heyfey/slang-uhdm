package p;
  typedef logic [1:0] l_t;
  typedef l_t [2:0] a_t;
endpackage
module dut (input p::a_t i, output logic [1:0] o);
  assign o = i[1];
endmodule
